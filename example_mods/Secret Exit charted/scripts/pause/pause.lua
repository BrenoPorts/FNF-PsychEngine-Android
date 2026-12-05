--lazy af recreation by kornelbut. credit would be neat

--read HOW TO ADD CREDITS AND DESCRIPTION.txt to know how to add them

local paused = false
local option = 1
local maxOption = 4
local android = false
pauseItems = {'Resume', 'Restart', 'Botplay', 'Exit', 'blackBG', 'redBG', 'fade', 'line'}
songs = {'Creative Exercise', 'Monkey Song', 'Mysterious'}
function onCreatePost()
    if buildTarget == 'android' then
        android = true
    end
end
function onCustomSubstateCreatePost(tag)
	if tag == 'pauseMenu' then
        makeLuaSprite('dim', '', 0, 0)
        makeGraphic('dim', 1280, 720, '000000')
        setObjectCamera('dim', 'other')
        setProperty('dim.alpha', 0.7)
        addLuaSprite('dim', true)
        makeLuaSprite('blackBG', '', -250, 0)
        makeGraphic('blackBG', 550, 720, '000000')
        setObjectCamera('blackBG', 'other')
        addLuaSprite('blackBG', true)
        makeLuaSprite('redBG', '', -250, 0)
        makeGraphic('redBG', 530, 720, 'FF0000')
        setObjectCamera('redBG', 'other')
        addLuaSprite('redBG', true)
        makeLuaSprite('fade', 'pauseMenu/fadeCuzIdkShaders', -250, 0)
        setObjectCamera('fade', 'other')
        addLuaSprite('fade', true)
        makeLuaSprite('line', '', 260, 0)
        makeGraphic('line', 5, 720, '000000')
        setObjectCamera('line', 'other')
        addLuaSprite('line', true)
        for i = 1, 4 do
            makeAnimatedLuaSprite(pauseItems[i], 'pauseMenu/Mario_pause_'..pauseItems[i], -180, 90+(i-1)*150)
            addAnimationByPrefix(pauseItems[i], 'off', pauseItems[i]..' white', 24, true)
            addAnimationByPrefix(pauseItems[i], 'on', pauseItems[i]..' basic', 24, true)
            setObjectCamera(pauseItems[i], 'other')
            scaleObject(pauseItems[i], 0.5, 0.5)
            addLuaSprite(pauseItems[i], true)
            playAnim(pauseItems[i], 'off')
        end
        for i = 1, #pauseItems do
            doTweenX(pauseItems[i], pauseItems[i], getProperty(pauseItems[i]..'.x') + 200, 0.3, 'backOut')
        end
        playingIn = 'freeplay'
        if isStoryMode then
            playingIn = 'story mode'
        end
        makeLuaText('playingin', playingIn, 650, 560, 30)
        setObjectCamera('playingin', 'other')
        setTextSize('playingin', 20)
        setTextFont('playingin', 'Pixel Emulator.otf')
        setTextBorder('playingin', 0)
        setTextAlignment('playingin', 'left')
        setProperty('playingin.alpha', 0)
        addLuaText('playingin')
        makeLuaText('credits',getTextFromFile('data/'..songPath..'/cred.txt'), 650, 560, 100)
        setObjectCamera('credits', 'other')
        setTextSize('credits', 17)
        setTextFont('credits', 'Pixel Emulator.otf')
        setTextBorder('credits', 0)
        setTextAlignment('credits', 'left')
        setProperty('credits.alpha', 0)
        addLuaText('credits')
        makeLuaSprite('under1', '', getProperty('credits.x'), getProperty('credits.y')-4)
        makeGraphic('under1', 650, 3, 'FFFFFF')
        setObjectCamera('under1', 'other')
        setProperty('under1.alpha', 0)
        addLuaSprite('under1', true)
        makeLuaText('name', songName, 650, 560, 60)
        setObjectCamera('name', 'other')
        setTextSize('name', 26)
        setTextFont('name', 'Pixel Emulator.otf')
        setTextBorder('name', 0)
        setTextAlignment('name', 'left')
        setProperty('name.alpha', 0)
        addLuaText('name')
        makeLuaText('desc', 'description\n\n'..getTextFromFile('data/'..songPath..'/desc.txt'), 650, 560, 610)
        setObjectCamera('desc', 'other')
        setTextSize('desc', 20)
        setTextFont('desc', 'Pixel Emulator.otf')
        setTextBorder('desc', 0)
        setTextAlignment('desc', 'left')
        setProperty('desc.alpha', 0)
        addLuaText('desc')
        makeLuaSprite('under2', '', getProperty('desc.x'), getProperty('desc.y') + 34)
        makeGraphic('under2', 650, 3, 'FFFFFF')
        setObjectCamera('under2', 'other')
        setProperty('under2.alpha', 0)
        addLuaSprite('under2', true)
        makeLuaText('bot', 'BOTPLAY', 1200, 1120, 670)
        setObjectCamera('bot', 'other')
        setTextSize('bot', 30)
        setTextBorder('botplayText', 0)
        setTextAlignment('bot', 'left')
        setProperty('bot.visible', getProperty('cpuControlled'))
        addLuaText('bot')
        playAnim('Resume', 'on')
        mobile()
	end
end
function mobile()
    if android then
        makeAnimatedLuaSprite('downButton', 'pauseMenu/abajo',0,588)
        makeAnimatedLuaSprite('upButton', 'pauseMenu/arriba',0,456)
        makeAnimatedLuaSprite('confirmButton', 'pauseMenu/confirmacion',1150,588)
        for i, but in pairs({'down','up','confirm'}) do
            addAnimationByPrefix(but..'Button','idle','a0',0,false)
            addLuaSprite(but..'Button')
            setObjectCamera(but..'Button','camOther')
            setProperty(but..'Button.alpha',0)
            doTweenAlpha(but..'ButtonAlpha',but..'Button',1,0.3,'backOut')
            setObjectOrder(but..'Button',99999)
        end
    end
end
function onCustomSubstateUpdate(tag)
	if tag == 'pauseMenu' then
        if luaPress('accept') then
            optionPicked()
        end
        optionSelection()
	end
end
objL = {'Resume','Restart','Botplay','Exit'}
function optionSelection()
    if luaPress('down') and option ~= maxOption then
        option = option + 1
        playSound('menu', 1)
    elseif luaPress('down') and option == maxOption then
        option = 1
        playSound('menu', 1)
    elseif luaPress('up') and option ~= 1 then
        option = option - 1
        playSound('menu', 1)
    elseif luaPress('up') and option == 1 then
        option = maxOption
        playSound('menu', 1)
    end
    if luaPress('down') or luaPress('up') then
        for i, opt in pairs(objL) do
            playAnim(opt,'off')
        end
        playAnim(objL[option],'on')
    end
end
function optionPicked()
    if option == 1 then
        stopSound(pauseMusic)
        removeButtons()
    elseif option == 2 then
        playSound('restart')
        stopSound(pauseMusic)
        restartSong()
    elseif option == 3 then
        setProperty('cpuControlled', not getProperty('cpuControlled'))
        setProperty('botplayTxt.visible', not getProperty('botplayTxt.visible'))
        setProperty('bot.visible', getProperty('cpuControlled'))
    elseif option == 4 then
        stopSound(pauseMusic)
        exitSong()
    end
end
function removeButtons()
    for i = 1, #pauseItems do
        removeLuaSprite(pauseItems[i], true)
    end
    for g, items in pairs({'dim','under1','under2','downButton','upButton','confirmButton'}) do
        removeLuaSprite(items, true)
    end
    for f, textos in pairs({'credits','name','desc','bot','playingin'}) do
        removeLuaText(textos, true)
    end
    if android then
        for i, but in pairs({'down','up','confirm'}) do
            removeLuaSprite(but..'Button')
        end
    end
    closeCustomSubstate('pauseMenu')
end
function onTweenCompleted(tag)
    if tag == 'Resume' then
        doTweenAlpha('playingin', 'playingin', 1, 0.2, 'linear')
        doTweenAlpha('credits', 'credits', 1, 0.2, 'linear')
        doTweenAlpha('under1', 'under1', 1, 0.2, 'linear')
        doTweenAlpha('name', 'name', 1, 0.2, 'linear')
    elseif tag == 'credits' then
        doTweenAlpha('desc', 'desc', 1, 0.2, 'linear')
        doTweenAlpha('under2', 'under2', 1, 0.2, 'linear')
        playSound(pauseMusic, 0, pauseMusic)
        soundFadeIn(pauseMusic, 20, 0, 1)
    end
end
function onSoundFinished(tag)
    if tag == pauseMusic then
        playSound(pauseMusic, 1, pauseMusic)
    end
end
function onPause()
    playSound('pause')
    pauseMusic = 'breakfast1'
    openCustomSubstate('pauseMenu', true)
    return Function_Stop
end
function onGameOver()
    closeCustomSubstate('pauseMenu')
end
function onGameOverStart()
	closeCustomSubstate('pauseMenu')
end
function luaPress(tag)
    if android then
        buto = false
        if tag == 'down' then
            if (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and (getMouseY('camHUD') > 588 and getMouseY('camHUD') < 720 and mouseClicked('left')) then
                buto = true
            end
        elseif tag == 'up' then
            if (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and (getMouseY('camHUD') > 456 and getMouseY('camHUD') < 588 and mouseClicked('left')) then
                buto = true
            end
        elseif tag == 'accept' then
            if (getMouseX('camHUD') > 1150 and getMouseX('camHUD') < 1280) and (getMouseY('camHUD') > 582.5 and getMouseY('camHUD') < 720 and mouseClicked('left')) then
                buto = true
            end
        end
        return buto
    else
        return keyJustPressed(tag)
    end
end