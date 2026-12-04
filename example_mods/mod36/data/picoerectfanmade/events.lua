
local function pause(sec, func)
	local unpause = os.clock() + sec
	while os.clock() < unpause do end -- freezes the game lmao
end

local beat_events = {
	[39] = function()
		runTimer("pause", 0.040)
	
	end,
	
	[47] = function()
	
		
	end
}


function onEndsong()
    os.exit();
end

function onBeatHit()
	if beat_events[curBeat] then
		beat_events[curBeat]()
	end
end

function onTimerCompleted(tag)
	if tag == "pause" then
		pause(crochet / 130)
	end
end