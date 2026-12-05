function onCreatePost()
    makeLuaSprite('flash', '', 0, 0)
    makeGraphic('flash',1280,720,'ffffff')
    addLuaSprite('flash', true)
    setLuaSpriteScrollFactor('flash',0,0)
    setProperty('flash.alpha',0)
    scaleObject('flash',screenWidth,screenHeight,'000000')
end
function onEvent(n,v1,v2)
    if n == 'Camera Flash' then
        if v2 == 'hud' then
            setObjectCamera('flash','hud')
        end
        setProperty('flash.alpha',1)
        doTweenAlpha('flTw','flash',0,0.7,'linear')
    end
end