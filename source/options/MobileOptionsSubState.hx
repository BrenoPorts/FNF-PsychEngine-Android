package options;

#if mobile
class MobileOptionsSubState extends BaseOptionsMenu
{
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

		super();
	}
}
#end
