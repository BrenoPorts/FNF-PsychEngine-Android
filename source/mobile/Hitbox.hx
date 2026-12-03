package mobile;

import flixel.FlxState;

class Hitbox extends FlxTypedGroup<TouchButton>
{
	static inline var STICKY_PADDING:Float = 45;

	public static final keys:Array<String> = ['note_left', 'note_down', 'note_up', 'note_right'];

	var lanes:Array<TouchButton> = [];
	var assignments:Map<Int, Int> = new Map<Int, Int>();
	var assignedFrame:Int = -1;
	var point:FlxPoint = FlxPoint.get();

	public function new(owner:FlxState, invisible:Bool = false)
	{
		super();

		var laneWidth:Int = Std.int(FlxG.width / 4);
		var colors:Array<FlxColor> = [];
		for (i in 0...4)
			colors.push(ClientPrefs.data.arrowRGB[i][0]);

		for (i in 0...4)
		{
			var x:Int = laneWidth * i;
			var width:Int = i == 3 ? FlxG.width - x : laneWidth;
			var lane:TouchButton = new TouchButton(x, 0, width, FlxG.height, colors[i], keys[i]);
			lane.owner = owner;
			lane.idleAlpha = 0;
			lane.pressedAlpha = invisible ? 0 : 0.3;
			var index:Int = i;
			lane.touchCheck = function() return isLaneTouched(index);
			add(lane);
			lanes.push(lane);
		}
	}

	public function getLane(index:Int):TouchButton
		return lanes[index];

	function isLaneTouched(index:Int):Bool
	{
		updateAssignments();
		for (lane in assignments)
			if (lane == index)
				return true;
		return false;
	}

	function updateAssignments():Void
	{
		if (assignedFrame == MobileInput.currentFrame)
			return;
		assignedFrame = MobileInput.currentFrame;

		var alive:Array<Int> = [];
		for (touch in FlxG.touches.list)
		{
			if (!touch.pressed || MobileInput.isBlocked(touch))
				continue;

			var id:Int = touch.touchPointID;
			alive.push(id);
			touch.getWorldPosition(lanes[0].getCameras()[0], point);

			var current:Int = assignments.exists(id) ? assignments.get(id) : -1;
			if (current != -1 && laneContains(lanes[current], STICKY_PADDING))
				continue;

			var found:Int = -1;
			for (i in 0...lanes.length)
			{
				if (laneContains(lanes[i], 0))
				{
					found = i;
					break;
				}
			}

			if (found == -1)
				assignments.remove(id);
			else
				assignments.set(id, found);
		}

		for (id in [for (key in assignments.keys()) key])
			if (!alive.contains(id))
				assignments.remove(id);
	}

	function laneContains(lane:TouchButton, padding:Float):Bool
	{
		return point.x >= lane.x - padding
			&& point.x < lane.x + lane.width + padding
			&& point.y >= lane.y - padding
			&& point.y < lane.y + lane.height + padding;
	}

	override function destroy():Void
	{
		point.put();
		lanes = [];
		assignments.clear();
		super.destroy();
	}
}
