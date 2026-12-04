package mobile.io;

import haxe.io.Bytes;
import haxe.io.BytesInput;
import haxe.io.Path;
import haxe.zip.Entry;
import haxe.zip.Reader;
import openfl.utils.Assets;

class ZipMods
{
	static var entries:Map<String, Entry> = new Map<String, Entry>();

	public static function load(register:String->Void):Void
	{
		for (id in Assets.list())
		{
			var asset:String = FileSystem.normalize(id);
			var parts:Array<String> = asset.split('/');
			if (parts.length != 2 || parts[0] != 'mods' || !asset.toLowerCase().endsWith('.zip'))
				continue;

			var list:List<Entry>;
			try
			{
				list = Reader.readZip(new BytesInput(Assets.getBytes(id)));
			}
			catch (e:Dynamic)
				continue;

			var files:Array<Entry> = [];
			for (entry in list)
			{
				var name:String = entry.fileName.replace('\\', '/');
				if (name.endsWith('/') || name.startsWith('__MACOSX/') || Path.withoutDirectory(name).startsWith('._'))
					continue;
				entry.fileName = name;
				files.push(entry);
			}

			var root:String = commonRoot(files);
			var mod:String = 'mods/' + Path.withoutExtension(parts[1]) + '/';
			for (entry in files)
			{
				var path:String = FileSystem.normalize(mod + entry.fileName.substr(root.length));
				entries.set(path, entry);
				register(path);
			}
		}
	}

	static function commonRoot(files:Array<Entry>):String
	{
		if (files.length == 0)
			return '';

		var first:String = files[0].fileName;
		var slash:Int = first.indexOf('/');
		if (slash < 1)
			return '';

		var root:String = first.substr(0, slash + 1);
		for (entry in files)
			if (!entry.fileName.startsWith(root))
				return '';
		return root;
	}

	public static inline function exists(path:String):Bool
		return entries.exists(FileSystem.normalize(path));

	public static function getBytes(path:String):Null<Bytes>
	{
		var entry:Entry = entries.get(FileSystem.normalize(path));
		if (entry == null)
			return null;
		return entry.compressed ? Reader.unzip(entry) : entry.data;
	}
}
