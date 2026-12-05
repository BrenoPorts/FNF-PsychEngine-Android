function onEvent(n,v1,v2)
    if n == 'MimicEvent' then
        if v1 == '0' then
            doTweenAlpha('gfIhy','gf',1,1,'linear')
        elseif v1 == '1' then
            playAnim('dad','preattack',true)
            setProperty('dad.specialAnim',true)
        elseif v1 == '1.1' then
            playAnim('dad','attack',true)
            setProperty('dad.specialAnim',true)
            playAnim('boyfriend','dodge',true)
            setProperty('boyfriend.specialAnim',true)
        elseif v1 == '2' then
            doTweenY('gfPipe','act2gfPipe',getProperty('act2gfPipe.y')-1000,1,'sineOut')
            doTweenY('gfY','gf',getProperty('gf.y')-1000,1,'sineOut')
            doTweenY('lgIconY','lgIcon.offset',0,2,'sineOut')
        elseif v1 == '2.1' then
            setProperty('dadGroup.x',-1450)
            setProperty('dadGroup.y',210)
            setObjectOrder('dadGroup',getObjectOrder('gfGroup'))
            setObjectOrder('dad',getObjectOrder('dadGroup'))
            doTweenY('dadY','dad',getProperty('dad.y')-800,1,'sineOut')
            doTweenY('dadIconY','dadIcon.offset',0,1,'sineOut')
        elseif v1 == '2.2' then
            doTweenY('yoshiY','yoshi',getProperty('yoshi.y') - 1020,1,'sineOut')
            doTweenY('yoshiIconY','yoshiIcon.offset',0,1,'sineOut')
        elseif v1 == '3' then
            playAnim('dad','dumbass',true)
            setProperty('dad.specialAnim',true)
            playAnim('gf','sadr',true)
            setProperty('gf.specialAnim',true)
        elseif v1 == '4' then
            triggerEvent('Change Character','dad','secretmario-dialogue')
            playAnim('dad','dialogue',true)
            setProperty('dad.specialAnim',true)
        end
    end
end