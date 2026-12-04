function onEvent(name, value1, value2)
	if name == "imagepopup" then
		makeLuaSprite('image', value1, -100,-50);
		setObjectCamera('image','other')
		addLuaSprite('image', true);
                setScrollFactor('image', 0.1, 0.1) --you can customize those numbers on the left for the x and y values you would like
		runTimer('wait', value2);
	end
end

function onTimerCompleted(tag, loops, loopsleft)
	if tag == 'wait' then
		doTweenAlpha('byebye', 'image', 0, 0.001, 'linear');
	end
end

function onTweenCompleted(tag)
	if tag == 'byebye' then
		removeLuaSprite('image', true);
	end
end