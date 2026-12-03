package mobile;

import flixel.FlxBasic;
import flixel.FlxState;

class MobileControls
{
	static inline var MARGIN:Int = 20;

	public static function createCamera():FlxCamera
	{
		var camera:FlxCamera = new FlxCamera();
		camera.bgColor = FlxColor.TRANSPARENT;
		FlxG.cameras.add(camera, false);
		return camera;
	}

	public static function destroyCamera(camera:FlxCamera):Void
	{
		if (camera != null && FlxG.cameras.list.contains(camera))
			FlxG.cameras.remove(camera);
	}

	public static function createBackButton(owner:FlxState, camera:FlxCamera):MobileButton
	{
		var button:MobileButton = new MobileButton('backButton', 'back', 'back', 0.65);
		button.owner = owner;
		button.setPosition(FlxG.width - button.width - MARGIN, FlxG.height - button.height - MARGIN);
		button.cameras = [camera];
		return button;
	}

	public static function createPauseButton(owner:FlxState, camera:FlxCamera, invisible:Bool = false):MobileButton
	{
		var button:MobileButton = new MobileButton('pauseButton', 'pause', 'pause', 0.9);
		button.owner = owner;
		button.setPosition(FlxG.width - button.width - MARGIN, MARGIN);
		button.cameras = [camera];
		if (invisible)
			button.alpha = 0;
		return button;
	}

	public static function createHitbox(owner:FlxState, camera:FlxCamera, invisible:Bool = false):Hitbox
	{
		var hitbox:Hitbox = new Hitbox(owner, invisible);
		hitbox.forEach(function(button:TouchButton) button.cameras = [camera]);
		return hitbox;
	}

	public static function tappedIndex(owner:FlxState, items:Array<FlxBasic>):Int
	{
		if (owner != MobileInput.topState())
			return -1;
		return TouchUtil.tappedIndex(items, TouchUtil.getStateCamera(owner));
	}

	public static function handleList(owner:FlxState, items:Array<FlxBasic>, selected:Int, change:Int->Void, selectedControl:String = 'accept', confirmOnTap:Bool = false):Bool
	{
		var index:Int = tappedIndex(owner, items);
		if (index == -1)
			return false;

		if (index != selected)
			change(index - selected);
		if (index == selected || confirmOnTap)
			MobileInput.inject(selectedControl);
		return true;
	}

	public static function handleChoice(owner:FlxState, isYes:Bool, ?yes:FlxBasic, ?no:FlxBasic):Bool
	{
		if (owner != MobileInput.topState())
			return false;

		var camera:FlxCamera = TouchUtil.getStateCamera(owner);
		for (touch in FlxG.touches.list)
		{
			if (!TouchUtil.isTap(touch))
				continue;

			var choice:Bool = touch.viewX < FlxG.width / 2;
			if (yes != null && touch.overlaps(yes, camera))
				choice = true;
			else if (no != null && touch.overlaps(no, camera))
				choice = false;

			MobileInput.inject(choice == isYes ? 'accept' : 'ui_left');
			return true;
		}
		return false;
	}

	public static function handleTap(owner:FlxState, ?object:FlxBasic, control:String):Bool
	{
		if (owner != MobileInput.topState() || !TouchUtil.tapped(object, TouchUtil.getStateCamera(owner)))
			return false;
		MobileInput.inject(control);
		return true;
	}
}
