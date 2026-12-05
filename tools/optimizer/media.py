import hashlib
import json
import os
import shutil
import subprocess
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

MEDIA_VERSION = "media-1"
MEDIA_EXTENSIONS = {".ogg": "ogg", ".mp4": "mp4"}
MEDIA_KINDS = ("ogg", "mp4")

DEFAULT_AUDIO = {
    "enabled": True,
    "quality": 3,
    "min_bitrate": 128000,
    "min_saving": 0.05,
}

DEFAULT_QUANTIZE = {
    "enabled": False,
    "quality": "70-95",
    "speed": 3,
    "min_saving": 0.05,
}

DEFAULT_VIDEO = {
    "enabled": True,
    "crf": 28,
    "preset": "veryfast",
    "max_height": 720,
    "max_bitrate": 2500000,
    "audio_bitrate": "96k",
    "min_saving": 0.05,
}


def available():
    return shutil.which("ffmpeg") is not None and shutil.which("ffprobe") is not None


def quantize_available():
    return shutil.which("pngquant") is not None


def probe(path):
    result = subprocess.run(
        ["ffprobe", "-v", "error", "-show_entries",
         "format=bit_rate,duration:stream=codec_type,codec_name,height,bit_rate,disposition",
         "-of", "json", str(path)],
        capture_output=True, text=True,
    )
    if result.returncode != 0:
        raise ValueError(result.stderr.strip() or "ffprobe failed")
    return json.loads(result.stdout or "{}")


def number(value, fallback=0.0):
    try:
        return float(value)
    except (TypeError, ValueError):
        return fallback


def audio_command(source, target, info, settings):
    streams = info.get("streams", [])
    bitrate = number(info.get("format", {}).get("bit_rate"))
    extra = any(stream.get("codec_type") != "audio" for stream in streams)
    if bitrate <= settings["min_bitrate"] and not extra:
        return None
    return ["ffmpeg", "-v", "error", "-y", "-i", str(source), "-map", "0:a:0", "-map_metadata", "-1",
            "-c:a", "libvorbis", "-q:a", str(settings["quality"]), str(target)]


def video_command(source, target, info, settings):
    streams = info.get("streams", [])
    video = next((stream for stream in streams if stream.get("codec_type") == "video"), None)
    if video is None:
        return None
    height = int(number(video.get("height")))
    bitrate = number(info.get("format", {}).get("bit_rate"))
    if height <= settings["max_height"] and bitrate <= settings["max_bitrate"]:
        return None
    has_audio = any(stream.get("codec_type") == "audio" for stream in streams)
    command = ["ffmpeg", "-v", "error", "-y", "-i", str(source), "-map", "0:v:0"]
    if has_audio:
        command += ["-map", "0:a:0"]
    command += ["-map_metadata", "-1",
                "-vf", f"scale=-2:'min({settings['max_height']},ih)':flags=lanczos",
                "-c:v", "libx264", "-preset", settings["preset"], "-crf", str(settings["crf"]),
                "-pix_fmt", "yuv420p"]
    if has_audio:
        command += ["-c:a", "aac", "-b:a", settings["audio_bitrate"]]
    command += ["-movflags", "+faststart", str(target)]
    return command


def cache_key(kind, settings, data):
    hasher = hashlib.sha256()
    hasher.update(MEDIA_VERSION.encode())
    hasher.update(kind.encode())
    hasher.update(json.dumps(settings, sort_keys=True).encode())
    hasher.update(data)
    return hasher.hexdigest()


class MediaCache:
    def __init__(self, directory):
        self.directory = Path(directory) / "media" if directory is not None else None
        if self.directory is not None:
            self.directory.mkdir(parents=True, exist_ok=True)

    def path(self, key):
        return self.directory / key[:2] / key

    def get(self, key):
        if self.directory is None:
            return None
        same = self.path(key).with_suffix(".same")
        if same.is_file():
            return b""
        target = self.path(key)
        return target.read_bytes() if target.is_file() else None

    def put(self, key, data):
        if self.directory is None:
            return
        target = self.path(key)
        target.parent.mkdir(parents=True, exist_ok=True)
        if data is None:
            target.with_suffix(".same").write_bytes(b"")
            return
        temp = target.with_name(f"{target.name}.{os.getpid()}.tmp")
        temp.write_bytes(data)
        os.replace(temp, target)


def quantize_png(full, settings):
    with tempfile.TemporaryDirectory(prefix="funkin-pngquant-") as temp:
        target = Path(temp) / "out.png"
        command = ["pngquant", "--quality", str(settings["quality"]), "--speed", str(settings["speed"]),
                   "--strip", "--skip-if-larger", "--force", "--output", str(target), "--", str(full)]
        result = subprocess.run(command, capture_output=True, text=True)
        if result.returncode in (98, 99):
            return None
        if result.returncode != 0 or not target.is_file():
            raise ValueError(result.stderr.strip() or f"pngquant exited with {result.returncode}")
        return target.read_bytes()


def encode(full, kind, settings):
    if kind == "pngquant":
        return quantize_png(full, settings)
    info = probe(full)
    with tempfile.TemporaryDirectory(prefix="funkin-media-") as temp:
        target = Path(temp) / ("out" + full.suffix)
        command = (audio_command if kind == "ogg" else video_command)(full, target, info, settings)
        if command is None:
            return None
        result = subprocess.run(command, capture_output=True, text=True)
        if result.returncode != 0 or not target.is_file():
            raise ValueError(result.stderr.strip() or "ffmpeg failed")
        before = number(info.get("format", {}).get("duration"))
        after = number(probe(target).get("format", {}).get("duration"))
        if before > 0 and abs(before - after) > 0.1:
            raise ValueError(f"duration changed from {before:.3f}s to {after:.3f}s")
        return target.read_bytes()


def process(root, job, settings, cache, write):
    full = root / job["path"]
    entry = {"path": job["path"], "kind": job["kind"]}
    try:
        data = full.read_bytes()
    except OSError as error:
        entry.update(status="failed", before=0, after=0, error=str(error))
        return entry

    before = len(data)
    kind_settings = settings[job["kind"]]
    key = cache_key(job["kind"], kind_settings, data)
    cached = cache.get(key)
    status = "cached"
    output = None

    if cached is None:
        status = "optimized"
        try:
            output = encode(full, job["kind"], kind_settings)
        except (ValueError, OSError) as error:
            entry.update(status="skipped", before=before, after=before, error=str(error))
            return entry
        if output is not None and len(output) > before * (1 - kind_settings["min_saving"]):
            output = None
        cache.put(key, output)
    elif len(cached) > 0:
        output = cached

    if output is None:
        entry.update(status="unchanged", before=before, after=before)
        return entry

    if write:
        temp = full.with_name(full.name + ".fopt-tmp")
        temp.write_bytes(output)
        os.replace(temp, full)
    entry.update(status=status, before=before, after=len(output))
    return entry


def resolve_settings(config):
    audio = dict(DEFAULT_AUDIO)
    audio.update(config.get("audio", {}))
    video = dict(DEFAULT_VIDEO)
    video.update(config.get("video", {}))
    quantize = dict(DEFAULT_QUANTIZE)
    quantize.update(config.get("png_quantize", {}))
    return {"ogg": audio, "mp4": video, "pngquant": quantize}


def run(root, jobs, config, cache_dir, threads, write):
    started = time.time()
    settings = resolve_settings(config)
    jobs = [job for job in jobs if settings[job["kind"]].get("enabled", True)]
    cache = MediaCache(cache_dir)
    workers = threads if threads > 0 else max(1, os.cpu_count() or 1)

    with ThreadPoolExecutor(max_workers=workers) as pool:
        files = list(pool.map(lambda job: process(root, job, settings, cache, write), jobs))

    totals = {"files": 0, "optimized": 0, "cached": 0, "unchanged": 0, "skipped": 0, "failed": 0, "before": 0, "after": 0}
    for entry in files:
        totals["files"] += 1
        totals[entry["status"]] += 1
        totals["before"] += entry["before"]
        totals["after"] += entry["after"]
    engine = "pngquant" if all(job["kind"] == "pngquant" for job in jobs) and jobs else "ffmpeg"
    report = {"engine": engine, "elapsed_ms": int((time.time() - started) * 1000), "threads": workers, "totals": totals, "files": files}
    return report, 1 if totals["failed"] else 0
