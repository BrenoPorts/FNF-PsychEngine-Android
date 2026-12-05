package mobile.io;

import lime.media.AudioBuffer;
import openfl.display.BitmapData;
import openfl.media.Sound;
import openfl.text.Font;
import openfl.utils.Assets;

class NativeAssets
{
	static var fonts:Map<String, String> = new Map<String, String>();

	public static function getBitmap(file:String, useCache:Bool = true):Null<BitmapData>
	{
		if (sys.FileSystem.exists(file))
			return BitmapData.fromFile(FileSystem.nativePath(file));

		FileSystem.buildIndex();
		if (ZipMods.exists(file))
		{
			var bytes = ZipMods.getBytes(file);
			return bytes != null ? BitmapData.fromBytes(bytes) : null;
		}

		if (Assets.exists(file, IMAGE))
			return Assets.getBitmapData(file, useCache);
		return null;
	}

	public static function getSound(file:String, useCache:Bool = true):Null<Sound>
	{
		if (sys.FileSystem.exists(file))
			return Sound.fromFile(FileSystem.nativePath(file));

		FileSystem.buildIndex();
		if (ZipMods.exists(file))
		{
			var bytes = ZipMods.getBytes(file);
			if (bytes == null)
				return null;
			var buffer:AudioBuffer = AudioBuffer.fromBytes(bytes);
			return buffer != null ? Sound.fromAudioBuffer(buffer) : null;
		}

		if (Assets.exists(file, SOUND))
			return Assets.getSound(file, useCache);
		return null;
	}

	public static function getFont(file:String):String
	{
		if (sys.FileSystem.exists(file))
			return FileSystem.nativePath(file);

		FileSystem.buildIndex();
		if (!ZipMods.exists(file))
			return file;

		var name:Null<String> = fonts.get(file);
		if (name == null)
		{
			var bytes = ZipMods.getBytes(file);
			var font:Font = bytes != null ? Font.fromBytes(bytes) : null;
			if (font == null)
				return file;
			Font.registerFont(font);
			name = font.fontName;
			fonts.set(file, name);
		}
		return name;
	}

	public static function getVideo(file:String):String
	{
		if (sys.FileSystem.exists(file))
			return FileSystem.nativePath(file);

		FileSystem.buildIndex();
		var bytes:Null<haxe.io.Bytes> = null;
		if (ZipMods.exists(file))
			bytes = ZipMods.getBytes(file);
		else if (Assets.exists(file))
			bytes = Assets.getBytes(file);
		if (bytes == null)
			return file;

		var folder:String = haxe.io.Path.addTrailingSlash(lime.system.System.applicationStorageDirectory) + 'videos/';
		var target:String = folder + haxe.crypto.Md5.encode(file) + '.' + haxe.io.Path.extension(file);
		try
		{
			if (!sys.FileSystem.exists(folder))
				sys.FileSystem.createDirectory(folder);
			if (!sys.FileSystem.exists(target) || sys.FileSystem.stat(target).size != bytes.length)
				sys.io.File.saveBytes(target, bytes);
			return target;
		}
		catch (e:Dynamic)
			return file;
	}
}
