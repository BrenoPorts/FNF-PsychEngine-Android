package mobile;

import androidmanager.content.Context;
import androidmanager.content.Storage;
import androidmanager.tools.PermissionUtils;
import haxe.io.Path;
import lime.system.System;
import openfl.utils.Assets;

class StorageUtil
{
	public static final types:Array<String> = ['Data', 'External', 'Media', 'Obb'];

	static inline final EXTERNAL_FOLDER:String = '.PsychEngine';
	static inline final MODS_FOLDER:String = 'mods/';

	public static var currentType(default, null):String = 'Data';
	public static var currentPath(default, null):String = '';

	public static function getSavedType():String
	{
		var type:Null<String> = FlxG.save.data != null ? FlxG.save.data.storageType : null;
		return type != null && types.contains(type) ? type : 'Data';
	}

	public static function hasExternalAccess():Bool
		return Storage.hasAllFilesAccess;

	public static function requestExternalAccess(callback:Bool->Void):Void
	{
		if (hasExternalAccess())
		{
			callback(true);
			return;
		}
		PermissionUtils.requestManageExternalStorage(callback);
	}

	public static function getStoragePath(type:String):String
	{
		var path:Null<String> = switch (type)
		{
			case 'External': hasExternalAccess() ? Storage.getPath(ROOT, EXTERNAL_FOLDER) : null;
			case 'Media': Context.getExternalMediaDir();
			case 'Obb': Context.getObbDir();
			default: Context.getExternalFilesDir();
		}

		if (!isUsable(path))
			path = Context.getExternalFilesDir();
		if (!isUsable(path))
			path = Context.getFilesDir();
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

	public static function init(?type:String):Void
	{
		currentType = type != null && types.contains(type) ? type : getSavedType();
		currentPath = getStoragePath(currentType);
		Sys.setCwd(currentPath);
		extractMods();
	}

	public static function extractMods():Void
	{
		if (sys.FileSystem.exists(MODS_FOLDER) && sys.FileSystem.isDirectory(MODS_FOLDER))
			return;

		sys.FileSystem.createDirectory(MODS_FOLDER);
		for (id in Assets.list())
		{
			if (!id.startsWith(MODS_FOLDER))
				continue;

			try
			{
				var directory:String = Path.directory(id);
				if (directory.length > 0 && !sys.FileSystem.exists(directory))
					sys.FileSystem.createDirectory(directory);
				sys.io.File.saveBytes(id, Assets.getBytes(id));
			}
			catch (e:Dynamic) {}
		}
	}

	public static function getCrashPath():String
	{
		var path:String = currentPath + 'crash/';
		if (!sys.FileSystem.exists(path))
			sys.FileSystem.createDirectory(path);
		return path;
	}
}
