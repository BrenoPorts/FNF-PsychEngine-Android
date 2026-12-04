function onCreate()
    makeAnimatedLuaSprite('sonicBoo','javiergrito',-200,-50)
    addAnimationByPrefix('sonicBoo','boo','Screamer',50,false)
    setProperty('sonicBoo.alpha',0.001)
    setObjectCamera('sonicBoo','other')
    scaleObject('sonicBoo', 1.2, 1.2);
    addLuaSprite('sonicBoo',true)
end
function onUpdate()
    if getProperty('sonicBoo.animation.curAnim.finished') then
        removeLuaSprite('sonicBoo',false)
    end
end
function onEvent(name)
    if name == 'sonicSpook' then
        addLuaSprite('sonicBoo',true)
        setProperty('sonicBoo.alpha',1)
        objectPlayAnimation('sonicBoo','boo',true)
        playSound('scrimer')
    end
end