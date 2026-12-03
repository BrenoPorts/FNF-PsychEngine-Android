package options;

#if mobile
class MobileOptionsSubState extends BaseOptionsMenu
{
	var storageOption:Option;
	var previousStorage:String;

	public function new()
	{
		title = Language.getPhrase('mobile_menu', 'Mobile Options');
		rpcTitle = 'Mobile Options Menu';

		var option:Option = new Option('Invisible Hitbox',
			'If checked, the hitbox lanes stay invisible while you press them.',
			'invisibleHitbox',
			BOOL);
		addOption(option);

		var option:Option = new Option('Invisible Pause Button',
			'If checked, the pause button is invisible during songs, but still works when tapped.',
			'invisiblePauseButton',
			BOOL);
		addOption(option);

		previousStorage = StorageUtil.currentType;
		storageOption = new Option('Storage Type',
			'Where the mods folder is stored.\nData: Android/data | External: .PsychEngine | Media: Android/media | Obb: Android/obb',
			'storageType',
			STRING,
			StorageUtil.types);
		addOption(storageOption);
		storageOption.onChange = onChangeStorage;

		super();
	}

	function onChangeStorage():Void
	{
		var selected:String = ClientPrefs.data.storageType;
		if (selected != 'External' || StorageUtil.hasExternalAccess())
			return;

		StorageUtil.requestExternalAccess(function(granted:Bool)
		{
			if (granted || ClientPrefs.data.storageType != 'External')
				return;

			var fallback:String = previousStorage == 'External' ? 'Data' : previousStorage;
			storageOption.setValue(fallback);
			storageOption.curOption = StorageUtil.types.indexOf(fallback);
			updateTextFrom(storageOption);
		});
	}

	override function close():Void
	{
		var selected:String = ClientPrefs.data.storageType;
		if (selected == 'External' && !StorageUtil.hasExternalAccess())
			ClientPrefs.data.storageType = selected = 'Data';

		ClientPrefs.saveSettings();

		if (selected != StorageUtil.currentType)
		{
			StorageUtil.init(selected);
			states.FreeplayState.clearCache();
			Mods.pushGlobalMods();
			Mods.loadTopMod();
		}

		super.close();
	}
}
#end
