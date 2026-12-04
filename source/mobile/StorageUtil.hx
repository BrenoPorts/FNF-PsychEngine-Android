package mobile;

import androidmanager.content.Context;
import haxe.io.Path;
import lime.system.System;

class StorageUtil
{
	public static var currentPath(default, null):String = '';

	public static function getInternalPath():String
	{
		var path:Null<String> = Context.getFilesDir();
		if (!isUsable(path))
			path = System.applicationStorageDirectory;
		return Path.addTrailingSlash(path);
	}

	static function isUsable(path:Null<String>):Bool
	{
		if (path == null || path.length == 0)
			return false;
		try
		{
			if (!sys.FileSystem.exists(path))
				sys.FileSystem.createDirectory(path);
			return sys.FileSystem.exists(path) && sys.FileSystem.isDirectory(path);
		}
		catch (e:Dynamic)
			return false;
	}

	public static function init():Void
	{
		currentPath = getInternalPath();
		Sys.setCwd(currentPath);
	}

	public static function getCrashPath():String
	{
		var path:String = currentPath + 'crash/';
		if (!sys.FileSystem.exists(path))
			sys.FileSystem.createDirectory(path);
		return path;
	}
}
