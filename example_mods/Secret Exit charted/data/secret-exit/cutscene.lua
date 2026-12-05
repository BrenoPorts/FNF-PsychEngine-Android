local startIntro = 'Secret Intro'
local cutplayed = true
function onCreate()
    if isStoryMode and not seenCutscene then
        cutplayed = false
    end
end
function onStartCountdown()
    if not cutplayed then
        startVideo(startIntro, true)
        setProperty('camGame.alpha',0.001)
        startIntro = 'n'
        cutplayed = true
        return Function_Stop;
    end
end