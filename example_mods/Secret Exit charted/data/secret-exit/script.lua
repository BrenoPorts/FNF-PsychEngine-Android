function onCreate()
    addLuaScript('spegCharScript')
    addLuaScript('extra_scripts/camFade')
    addLuaScript('extra_scripts/extraIcon')
addLuaScript('custom_events/Set Cam Zoom')
    makeAnimatedLuaSprite('starsIntro','mario/allfinal/act1/All_Stars_Intro')
    addAnimationByPrefix('starsIntro','anim','intro anim',21,false)
    setObjectCamera('starsIntro','other')
    addLuaSprite('starsIntro',true)
    setProperty('starsIntro.alpha',0.001)
    makeLuaSprite('red', '', 0, 0)
    makeGraphic('red',1280,720,'FF0000')
    addLuaSprite('red', true)
    setProperty('red.alpha',0)
    scaleObject('red',screenWidth,screenHeight)
    setLuaSpriteScrollFactor('red',0,0)
    makeAnimatedLuaSprite('act4end','mario/allfinal/act4/Act_4_FINALE_DEATH',100)
    addAnimationByPrefix('act4end','anim','Death',24,false)
    scaleObject('act4end',0.8,0.8)
    setScrollFactor('act4end',0,0)
    setProperty('act4end.alpha',0.001)
    addLuaSprite('act4end',true)
    setProperty('introSoundsSuffix','-silence')
    makeAnimatedLuaSprite('Act2Intro','mario/allfinal/act1/Act_2_Intro',0,0)
    addAnimationByPrefix('Act2Intro','anim','Anim1',24,false)
    scaleObject('Act2Intro',1.2,1.2)
    updateHitbox('Act2Intro')
    setObjectCamera('Act2Intro','other')
    setProperty('Act2Intro.alpha',0.001)
    screenCenter('Act2Intro')
    addLuaSprite('Act2Intro',false)
    makeAnimatedLuaSprite('Act2Eye','mario/allfinal/act1/Act_2_Intro',0,0)
    setObjectCamera('Act2Eye','other')
    scaleObject('Act2Eye',0.8,0.8)
    addAnimationByPrefix('Act2Eye','eyes','EyesBG',24,false)
    screenCenter('Act2Eye')
    setProperty('Act2Eye.x',getProperty('Act2Eye.x')-220)
    addLuaSprite('Act2Eye',true)
    updateHitbox('Act2Eye')
    setProperty('Act2Eye.alpha',0.001)
    setProperty('Act2Eye.alpha',0.001)
    makeLuaSprite('1Up','1Up',530,300)
    setObjectCamera('1Up','other')
    setProperty('1Up.alpha',0.0001)
    scaleObject('1Up',0.35,0.35)
    addLuaSprite('1Up',true)
end
curIcon = 0
function onCreatePost()
    setZoom(0.65,'gf')
    setZoom(0.65,'bf')
    setZoom(0.4,'dad')
    addExtraIcon('gfIcon','gf',true)
    setCamPos('bfX+150','bfY-30','gf')
    setCamPos(-400,150,'dad')
    setProperty('camGame.alpha',0.001)
    setProperty('camHUD.alpha',0.001)
end
function onSongStart()
    setProperty('starsIntro.alpha',1)
    playAnim('starsIntro','anim',true)
end

function removeFromMemory(image,isCharacter)
    if not isCharacter then
        callScript('scripts/optimization','removeFromMemory',{image})
    else
        callScript('scripts/optimization','removeCharacterFromMemory',{image})
    end
end
function onUpdatePost()
    animOm = getProperty('dad.animation.curAnim.name')
    if getProperty('omega.animation.curAnim.finished') then
        if getProperty('omega.animation.curAnim.name') == 'exit' then
            callScript('spegCharScript','removeCharacter',{'omega'})
        end
    end
    if stringStartsWith(animOm,'exit') then
        if getProperty('dad.animation.curAnim.finished') then
            if animOm == 'exit1' then
                playAnim('dad','exit2',false)
                setProperty('dad.specialAnim',true)
                doTweenZoom('gameZoom','camGame',getProperty('defaultCamZoom')+1,0.7,'cubeIn')
            elseif animOm == 'exit2' then
                if getProperty('dad.alpha') == 1 then
                setProperty('dad.alpha',0)
                end
            end
        end
    end
end
v = {'hud','FFFFFF'}
function onEvent(name,v1,v2)
    if name == 'flash' then
        v = {'hud','FFFFFF'}
        if v1 ~= '' then
            v[1] = v1
        end
        if v2 ~= '' then
            v[2] = v2
        end
        cameraFlash(v[1],v[2],0.5)
    elseif name == 'Triggers All Stars' then
        if v1 == 'tumama' then
            doTweenColor("endColor", "end", "#000000", 1, "linear")
            doTweenColor("act4TV", "act4TV", "#000000", 1, "linear")
        end
        if v1 == '9' then
            if v2 == '1' then --all stars act 2
                extraIcon('setIconProperty',{'picoIcon','followAlpha',false})
                extraIcon('setIconProperty',{'gfIcon','followAlpha',false})
                setOffs(50,'yoshi')
                setZoom(0.7,'bf')
                setZoom(0.7,'pico')
                setZoom(0.6,'dad')
                setZoom(0.6,'gf')
                setZoom(0.6,'yoshi')
                setCamPos(-500,990,'bf')
                setCamPos(-500,990,'pico')
                setCamPos(-500,850,'dad')
                setCamPos(-500,880,'gf')
                setCamPos(-350,900,'yoshi')
                addExtraIcon('lgIcon','LG',false)
                extraIcon('setIconProperty',{'lgIcon','followAlpha',false})
                extraIcon('setIconAsPrincipal',{'lgIcon'})
                addExtraIcon('yoshiIcon','Y0SH',false)
                extraIcon('setIconProperty',{'yoshiIcon','followAlpha',false})
                addExtraIcon('dadIcon','W4R',false)
                extraIcon('setIconProperty',{'dadIcon','followAlpha',false})
                setProperty('lgIcon.offset.y',not downscroll and -700 or 700)
                setProperty('dadIcon.offset.y',getProperty('lgIcon.offset.y'))
                setProperty('yoshiIcon.offset.y',getProperty('lgIcon.offset.y'))
                setProperty('picoIcon.alpha',0)
                loadGraphic('gfIcon','icons/icon-gf',150,150)
            elseif v2 == '2' then --so cool
                setProperty('gfIcon.alpha',0)
                setProperty('dadIcon.alpha',0)
                setProperty('lgIcon.alpha',0)
                setProperty('iconP2.alpha',1)
                setCamPos(1011,558.5)
                setZoom(0.66)
                setOffs(0)
            elseif v2 == '3' then --grandad
                setZoom(0.8)
                setCamPos(1120,750,'bf')
                setCamPos(120,650,'dad')
                setOffs(25)
            elseif v2 == '4' then --somari
                setOffs(0)
                setCamPos(770,470)
                setZoom(1.7)
            elseif v2 == '5' then --ihy
                setZoom(0.7)
                setOffs(30)
                setCamPos(920,550,'bf')
                setCamPos(220,300,'dad')
            elseif v2 == '6' then --alone
                setProperty('picoIcon.alpha',1)
                setZoom(0.8)
                setCamPos(720,450,'bf')
                setCamPos(620,450,'gf')
                setCamPos(420,450,'dad')
            elseif v2 == '7' then --apparition
                setProperty('picoIcon.alpha',0)
                setCamPos(620,550)
                setOffs(60,'bf')
                setOffs(30,'dad')
                setZoom(1,'bf')
                setZoom(1.1,'dad')
            elseif v2 == '8' then --turmoil
                setCamPos(970,550,'bf')
                setCamPos(420,500,'dad')
                setZoom(0.9)
                setOffs(30)
            elseif v2 == '9' then --dark forest
                setCamPos(1020,550,'bf')
                setCamPos(220,150,'dad')
                setZoom(0.45,'bf')
                setZoom(0.6,'dad')
                setOffs(60)
            elseif v2 == '10' then --bad day
                setProperty('gfIcon.alpha',1)
                setProperty('picoIcon.alpha',1)
                setCamPos(650,380,'bf')
                setCamPos(580,380,'pico')
                setCamPos(720,380,'gf')
                setCamPos(520,380,'dad')
                setOffs(20)
                setOffs(10)
                setZoom(1.1)
                setZoom(1.4,'dad')
            elseif v2 == '11' then --day out
                setCamPos(620,450,'dad')
                setCamPos(920,450,'gf')
                setOffs(30)
                setZoom(0.9)
                setProperty('camHUD.alpha',0)
            elseif v2 == '12' then --dictator
                setCamPos(220,350)
            elseif v2 == '13' then --no hope
                setProperty('camHUD.alpha',1)
                setCamPos(380,450,'dad')
                setCamPos(1320,520,'bf')
                setCamPos(1190,520,'pico')
                setCamPos(1450,520,'gf')
                setZoom(0.7)
            elseif v2 == '14' then --racetraitors
                setProperty('camHUD.alpha',0)
                setCamPos(420,450)
                setZoom(0.9)
                setOffs(0)
                setProperty('cameraSpeed',99999)
            elseif v2 == '15' then --golden land
                setProperty('gfIcon.alpha',0)
                setProperty('picoIcon.alpha',0)
                setCamPos(720,500,'bf')
                setCamPos(420,450,'dad')
                setZoom(1)
            elseif v2 == '16' then --no party
                setCamPos(700,340)
                setZoom(1)
                setOffs(0)
                setProperty('cameraSpeed',99999)
            elseif v2 == '17' then --paranoia
                setCamPos(260,270,'dad')
                setCamPos(1220,570,'bf')
                setZoom(0.7,'bf')
                setZoom(0.55,'dad')
                setOffs(30)
                setProperty('cameraSpeed', 1)
            elseif v2 == '18' then --overdue
                setCamPos(900,550,'bf')
                setCamPos(-80,450,'dad')
                setZoom(0.5,'dad')
                setZoom(0.6,'bf')
            elseif v2 == '19' then --powerdown
                setZoom(0.5,'bf')
                setZoom(0.25,'dad')
                setCamPos(80,-550,'dad')
                setCamPos(1120,550,'bf')
            elseif v2 == '20' then --promotion
                setCamPos(850,550)
                setZoom(0.8)
            elseif v2 == '21' then --the end
                setCamPos(350,450,'dad')
                setCamPos(820,500,'bf')
                setZoom(0.5)
            elseif v2 == '22' then --abandoned
                setCamPos(450,50)
                setZoom(1.2)
            elseif v2 == '23' then --unbeatable
                setCamPos(620,450)
                setZoom(0.9)
            elseif v2 == '24' then
                setCamPos(450,350)
                setZoom(1)
                setProperty('picoIcon.alpha',1)
                setProperty('gfIcon.alpha',1)
            elseif v2 == '25' then
                setProperty('cameraSpeed',1)
                setProperty('camHUD.visible',true)
                setProperty('gfIcon.alpha',1)
                setProperty('picoIcon.alpha',1)
                setZoom(1.4,'pico')
                setZoom(1.4,'bf')
                setZoom(1.4,'gf')
                setZoom(1,'dad')
                addExtraIcon('gfIcon','gf',true)
                setCamPos(100,300,'dad')
                setCamPos(450,350,'bf')
                setCamPos(700,350,'gf')
                setCamPos(950,350,'pico')
                setOffs(20,'pico')
                setOffs(20,'bf')
                setOffs(20,'gf')
                setOffs(30,'dad')
            end
        elseif v1 == '10k' then
            setProperty('camHUD.alpha',1)
            camFade('other','000000',1,'linear')
        elseif v1 == 'jajaMx' then
            setZoom(0.25,'dad')
            setCamPos(80,-550,'dad')
        elseif v1 == '0' then
            cameraFlash('hud','FF0000',0.5)
            setProperty('camGame.alpha',1)
            setProperty('camHUD.alpha',1)
            removeLuaSprite('starsIntro',true)
            removeFromMemory('mario/allfinal/act1/All_Stars_Intro')
        elseif v1 == '1' then
            if v2 == '0' then
                setProperty('camGame.visible',false)
                setProperty('camHUD.visible',false)
            elseif v2 == '1' then
                playAnim('Act2Intro','anim',true)
                setProperty('Act2Intro.y',getProperty('Act2Intro.y')+200)
                setProperty('Act2Intro.angle',-20)
                doTweenAngle('Act2IntroAngle','Act2Intro',10,2,'expoOut')
                doTweenY('Act2IntroY','Act2Intro',getProperty('Act2Intro.y')-300,1,'linear')
                doTweenX('Act2IntroScaleX','Act2Intro.scale',0.2,1,'linear')
                doTweenY('Act2IntroScaleY','Act2Intro.scale',0.2,1,'linear')
                doTweenAlpha('Act2IntroAlpha','Act2Intro',1,0.2,'cubeIn')
            elseif v2 == '2' then
                cancelTween('Act2IntroAlpha')
                doTweenAlpha('Act2IntroAlpha','Act2Intro',0,0.6,'cubeIn')
            elseif v2 == '3' then
                playAnim('Act2Eye','eyes',true)
                doTweenAlpha('Act2EyesAlpha','Act2Eye',1,0.3,'circOut')
                setProperty('Act2Eye.y',getProperty('Act2Eye.y')+150)
                doTweenY('Act2EyesY','Act2Eye',getProperty('Act2Eye.y')-100,0.3,'circOut')
                doTweenX('Act2EyesScaleX','Act2Eye.scale',1.1,0.6,'expoIn')
                doTweenY('Act2EyesScaleY','Act2Eye.scale',1.1,0.6,'expoIn')
            end
        elseif v1 == '1.5' then
            if v2 == '0' then
                doTweenY('bif','gfGroup',getProperty('gfGroup.y')-1000,1,'sineOut')
                doTweenY('bifP','act4pipe2',getProperty('act4pipe2.y')-1000,1,'sineOut')
                doTweenY('bifI','gfIcon.offset',0,1,'sineOut')
            elseif v2 == '0.3' then
                doTweenAlpha('bbg','bbg',1,0.5,'sineOut')
            elseif v2 == '3.34' then
                finaleAlpha(1)
            elseif v2 == '0.4' then
                doTweenAlpha('bbg','bbg',0,0.5,'sineOut')
            elseif v2 == '0.01' then
                --setCamPos('bfX+350','bfY-300','all')
                setCamPos('gfX+200','gfY','gf')
            elseif v2 == '15' then
                doTweenAlpha('1UpAp','1Up',1,0.7,'linear')
                doTweenY('1Up','1Up',getProperty('1Up.y')-300,5,'linear')
                setProperty('pico.alpha',1)
                setProperty('act4pipe3.alpha',1)
            elseif v2 == '15.1' then
                doTweenAlpha('1UpDis','1Up',0,0.7,'linear')
                setProperty('picoIcon.offset.y',0)
            elseif v2 == '15.2' then
                doTweenAlpha('red','red',0,1,'linear')
            elseif v2 == '15.3' then
                cancelTween('1Up')
                cancelTween('1UpDis')
                cancelTween('1UpAp')
                if getProperty('1Up.alpha') ~= 0 then
                    setProperty('1Up.alpha', 0)
                end
            elseif v2 == '0.21' then
                tweenHud(0,0.5,'linear')
            elseif v2 == '3.34' then
                for i, eco in pairs({'boyfriend','gf','dad','act4pipe3','act4pipe2','act4pipe'}) do
                    setProperty(aco..'.alpha',1)
                end
            end
        elseif v1 == '2' then
            if v2 == '1' then
                cancelTween('Act2IntroY')
                cancelTween('Act2IntroAngle')
               cancelTween('Act2IntroScaleX')
               cancelTween('Act2IntroScaleY')
                cancelTween('Act2IntroAlpha')
                cancelTween('Act2EyesAlpha')
                cancelTween('Act2EyesScaleX')
                cancelTween('Act2EyesScaleY')
                removeLuaSprite('Act2Intro',true)
                removeLuaSprite('Act2Eye',true)
                setProperty('camGame.visible',true)
                setProperty('camHUD.visible',true)
                cameraFlash('hud','000000',0.2)
                removeExtraIcon('gfIcon',false)
                if getSongPosition() < 223910 then
                    addCharacterToList('w4r','dad')
                    addCharacterToList('lg2','gf')
                    setProperty('gf.visible',false)
                    precacheImage('characters/W4R_Assets_New')
                    if not hideHud then
                        addExtraIcon('gfIcon','LG',false)
                        extraIcon('setIconProperty',{'gfIcon','followAlpha',false})
                        extraIcon('setIconAsPrincipal',{'gfIcon'})

                        addExtraIcon('yoshiIcon','Y0SH',false)
                        extraIcon('setIconProperty',{'yoshiIcon','followAlpha',false})

                        addExtraIcon('dadIcon','W4R',false)
                        extraIcon('setIconProperty',{'dadIcon','followAlpha',false})
                        setProperty('gfIcon.offset.y',not downscroll and -700 or 700)
                        setProperty('dadIcon.offset.y',getProperty('gfIcon.offset.y'))
                        setProperty('yoshiIcon.offset.y',getProperty('gfIcon.offset.y'))
                    end
                end
                removeFromMemory('mario_ultra1',true)
                setOffs(50,'yoshi')
                setZoom(0.7,'bf')
                setZoom(0.6,'dad')
                setZoom(0.6,'gf')
                setZoom(0.6,'yoshi')
                setCamPos(-500,990,'bf')
                setCamPos(-500,850,'dad')
                setCamPos(-500,880,'gf')
                setCamPos(-350,900,'yoshi')
            elseif v2 == '5.1234' then
                --setZoom(0.9,'all')
                setZoom(1,'bf')
                setZoom(1,'gf')
                --[[setCamPos('bfX+200','bfY-300','all')
                setCamPos('bfX','bfY','bf')
                setCamPos('gfX','gfY','gf')]]
                for strums = 0,3 do
                    setPropertyFromGroup('opponentStrums',strums,'alpha',0)
                    if not middlescroll then
                        setPropertyFromGroup('playerStrums',strums,'x',412+(112*strums))
                    end
                end
                setProperty('isCameraOnForcedPos',false)
                --setZoom(nil,nil)
                setCamPos(nil,nil)
                setCamPos(635,519,'bf')
                setCamPos(1300,550,'gf')
            elseif v2 == '777' then
                setZoom(1.4,'pico')
                setZoom(1.4,'bf')
                setZoom(1.4,'gf')
                setZoom(1,'dad')
                addExtraIcon('gfIcon','gf',true)
                setCamPos(100,300,'dad')
                setCamPos(450,350,'bf')
                setCamPos(700,350,'gf')
                setCamPos(950,350,'pico')
                setOffs(20,'pico')
                setOffs(20,'bf')
                setOffs(20,'gf')
                setOffs(30,'dad')
                addExtraIcon('picoIcon','pico',true)
                setProperty('picoIcon.offset.y',not downscroll and -700 or 700)
                setProperty('iconP1.alpha',0)
                for strums = 0,3 do
                    if not middlescroll then
                        setPropertyFromGroup('opponentStrums',strums,'alpha',1)
                        setPropertyFromGroup('playerStrums',strums,'x',732 + (112*strums))
                    else
                        setPropertyFromGroup('opponentStrums',strums,'alpha',0.35)
                    end
                finaleAlpha(0)
                tweenHud(1,0.00001,'linear')
                end
            elseif v2 == '4.66654' then
                removeLuaSprite('gfIcon')
            elseif v2 == '13.5' then
                tweenFinal(0,1)
                setObjectOrder('bbg',999999)
            elseif v2 == '13.7' then
                doTweenAlpha('bbgAlpha','bbg',1,1,'linear')
            elseif v2 == '13.9' then
                doTweenAlpha('hudAlpha','camHUD',0,1,'linear')
            elseif v2 == '3.14' then
                setZoom(1.4,'bf')
                setZoom(1.4,'gf')
                setZoom(1,'dad')
                setCamPos(100,300,'dad')
                setCamPos(450,350,'bf')
                setCamPos(700,350,'gf')
                setOffs(20,'bf')
                setOffs(20,'gf')
                setOffs(30,'dad')
                removeLuaSprite('gfIcon')
                removeLuaSprite('dadIcon')
                removeLuaSprite('yoshiIcon')
                addExtraIcon('gfIcon','bf',true)
                setProperty('gfIcon.offset.y',not downscroll and -700 or 700)
                cancelTween('iconP2Alpha')
                cancelTween('gfY')
                cancelTween('gfIconY')
                cancelTween('dadY')
                cancelTween('dadIconY')
                cancelTween('yoshiY')
                cancelTween('yoshiIconY')
                setProperty('iconP2.alpha',1)
            elseif v2 == '13' then
                setProperty('isCameraOnForcedPos',false)
                setZoom(nil,nil)
                setCamPos(450,350)
                if version > '0.6.3' then
                    setProperty('camGame.scroll.x',-300)
                    setProperty('camGame.scroll.y',-50)
                end
                setOffs(20)
            elseif v2 == '2.1' then
                camFade('game','000000',0.5,true)
            elseif v2 == '2.2024' then
                cancelTween('hudY')
                cancelTween('hudAngle')
                camFade('game','000000',0.5,true)
                setProperty('camHUD.angle',0)
                setProperty('camHUD.y',0)
                doTweenAlpha('hudAlpha','camHUD',1,1,'linear')
            elseif v2 == '4.2' then
                setZoom(0.5,'bf')
                setZoom(0.5,'dad')
                setCamPos(360,450,'dad')
                setCamPos(1120,550,'bf')
            elseif v2 == '2.5' then
                addLuaScript('extra_scripts/camLerp')
                camFade('game','000000',0.5,true)
                playAnim('boyfriend','intro',true)
                setProperty('boyfriend.specialAnim',true)
                setProperty('dad.y',getProperty('dad.y')-1200)
                extraIcon('setIconProperty',{'dadIcon','followAlpha',false})
            elseif v2 == '3' then
                cancelTween('gameZoom3')
                cancelTween('gameZoom4')
               removeFromMemory('bfsad',true)
                removeFromMemory('gx',true)
                setZoom(1.4,'bf')
                setZoom(1.4,'gf')
                setZoom(1,'dad')
                setCamPos(100,300,'dad')
                setCamPos(350,350,'bf')
                setCamPos(450,350,'gf')
                setOffs(20,'bf')
                setOffs(20,'gf')
                setOffs(30,'dad')
            elseif v2 == '4' then
                setProperty('isCameraOnForcedPos',false)
                setZoom(nil,nil)
                setCamPos(nil,nil)-- Reset Pos
                for strums = 0,3 do
                    setPropertyFromGroup('opponentStrums',strums,'alpha',0)
                    if not middlescroll then
                        setPropertyFromGroup('playerStrums',strums,'x',412+(112*strums))
                    end
                end
                setProperty('dadIcon.offset.y',-700)
                setProperty('starsIcons.alpha',0)
            elseif v2 == '5' then
                setProperty('dadIcon.offset.y',0)
                cancelTween('memoryAlphaEnter')
               cancelTween('memoryAlphaExit')
                cancelTween('memoryExeAlpha')
               removeLuaSprite('memory',true)
                removeLuaSprite('memoryExe',true)
                triggerEvent('Change Character','bf','bf_ultrafinale3')
                triggerEvent('Change Character','dad','mario_ultra3')
                removeFromMemory('bf_ultrafinale2',true)
                removeFromMemory('mario_ultra2',true)
                for strums = 0,3 do
                    if not middlescroll then
                        setPropertyFromGroup('opponentStrums',strums,'alpha',1)
                        setPropertyFromGroup('playerStrums',strums,'x',732 + (112*strums))
                    else
                        setPropertyFromGroup('opponentStrums',strums,'alpha',0.35)
                    end
                end
                cancelTween('gameZoom5')
                cancelTween('gameZoom6')
                if version > '0.6.3' then
                    setProperty('camGame.scroll.x',-300)
                    setProperty('camGame.scroll.y',-50)
                end
                setOffs(20)
                callScript('scripts/global_functions','hudAlpha',{1,0})
            elseif v2 == '7' then
                cameraFlash('hud','FFFFFF',0.5)
                removeLuaText('as5',true)
            end
        elseif v1 == '3' then
            if v2 == '' then
                playAnim('dad','scream',true)
                setProperty('dad.specialAnim',true)
                doTweenZoom('gameZoom','camGame',1,1,'circIn')
                setCamPos(-500,700,'dad')
            elseif v2 == '1' then
                doTweenZoom('gameZoom','camGame',getProperty('defaultCamZoom')+0.4,0.7,'cubeIn')
                setCamPos(-500,700,'all')
            end
        elseif v1 == '4' then
            if v2 == '0' then
                setCamPos(nil,nil,'all')
                doTweenAlpha('iconP2Alpha','iconP2',0,1,'sineIn')
                setProperty('gf.x',getProperty('gf.x')-50)
               setProperty('gf.y',getProperty('gf.y')+1000)
               setProperty('gf.visible',true)
                setProperty('gfGroup.visible',true)
                doTweenY('gfY','gf',getProperty('gf.y')-1000,1,'sineOut')
                doTweenY('gfIconY','gfIcon.offset',0,2,'sineOut')
            elseif v2 == '1' then
                setCamPos(nil,nil,'all')
                doTweenAlpha('iconP2Alpha','iconP2',0,1,'sineIn')
                setProperty('gf.x',getProperty('gf.x')-50)
               setProperty('gf.y',getProperty('gf.y')+1000)
               setProperty('gf.visible',true)
                setProperty('gfGroup.visible',true)
                doTweenY('gfY','gf',getProperty('gf.y')-1000,1,'sineOut')
                doTweenY('lgiconY','lgIcon.offset',0,2,'sineOut')
                setProperty('gf.alpha',1)
            elseif v2 == '1.5' then
                triggerEvent('Change Character','dad','w4r')
                setProperty('dad.y',getProperty('dad.y')+1000)
                setProperty('dad.alpha',1)
                setCamPos(-700,900,'dad')
            elseif v2 == '2' then
                doTweenY('dadY','dad',getProperty('dad.y')-1000,1,'sineOut')
                doTweenY('dadIconY','dadIcon.offset',0,1,'sineOut')
            elseif v2 == '3' then
                doTweenY('yoshiY','yoshi',getProperty('yoshi.y') - 1020,1,'sineOut')
                doTweenY('yoshiIconY','yoshiIcon.offset',0,1,'sineOut')
            end
        elseif v1 == '5' then
            camFade('game','000000',0.5)
            doTweenY('hudY','camHUD',200,2,'circIn')
            doTweenAngle('hudAngle','camHUD',30,2,'circIn')
            doTweenAlpha('hudAlpha','camHUD',0,2,'circIn')
        elseif v1 == '6' then
            if v2 == '1' then
                cancelTween('iconP2Alpha')
                setProperty('iconP2.alpha',1)
                callScript('extra_scripts/camLerp','setLerp',{0,nil,0.05})
                setCamPos(-800,460,'dad')
            elseif v2 == '2' then
               doTweenY('dadY','dad',getProperty('dad.y')+1200,3,'sineInOut')
            elseif v2 == '3' then
                cancelTween('hudY')
                cancelTween('hudAngle')
                setProperty('camHUD.angle',0)
                setProperty('camHUD.y',0)
                doTweenAlpha('hudAlpha','camHUD',1,1,'linear')
                --setCamPos(-800,460,'dad')
            elseif v2 == '3.5' then
                setCamPos(-520,460,'dad')
            elseif v2 == '4.5' then
                setZoom(0.5)
            setProperty('defaultCamZoom',0.5)
                setCamPos(-50,500)
            elseif v2 == '4.7' then
                doTweenZoom('gameZoom3','camGame',0.5,1,'circInOut')
                doTweenAlpha('hudAlpha','camHUD',0,1,'circIn')
                setCamPos(-50,650)
            elseif v2 == '5' then
                setProperty('isCameraOnForcedPos',true)
               setProperty('camFollow.x',100)
               setProperty('camFollow.y',200)
               setProperty('camOther.zoom',0.7)
              cameraFlash('other','000000',2)
               doTweenZoom('otherZoom','camOther',1,1,'cubeOut')
                doTweenX('act4ScaleX','act4intro.scale',5.2,11,'linear')
                doTweenY('act4ScaleY','act4intro.scale',5.2,11,'linear')
                doTweenAlpha('act4introAlpha','act4intro',1,0.3,'circOut')
                playAnim('act4intro','anim',true)
            elseif v2 == '6' then
                setProperty('isCameraOnForcedPos',false)
                cancelTween('gameAlpha')
                cancelTween('hudAlpha')
              cameraFlash('hud','000000',0.5)
               setProperty('camGame.alpha',1)
                setProperty('camHUD.alpha',1)
                cancelTween('act4introAlpha')
              setProperty('camGame.zoom',1.4)
                doTweenAlpha('act4introAlphaExit','act4intro',0,0.7,'circIn')
            end
        elseif v1 == '7' then
            if v2 == '' then
                camFade('game','000000',1.6,false)
                setProperty('isCameraOnForcedPos',true)
                doCamTween('bfX+140','bfY+50',1,'circInOut')
            elseif v2 == '1' then
                setProperty('defaultCamZoom',0.6)
                makeLuaSprite('memory','mario/allfinal/act4/memory',getProperty('boyfriend.x')-1050,getProperty('boyfriend.y')+50)
                scaleObject('memory',8,8)
                setProperty('memory.alpha',0)
                setProperty('memory.velocity.y',-50)
                doTweenAlpha('memoryAlphaEnter','memory',0.5,6,'quartInOut')
                addLuaSprite('memory',true)
            elseif v2 == '2' then
                makeLuaSprite('memoryExe','mario/allfinal/act4/she got infected with the exe',(getProperty('boyfriend.x')+500)-200,getProperty('boyfriend.y')-700)
                scaleObject('memoryExe',8,8)
                setProperty('memoryExe.alpha',0)
                setProperty('memoryExe.velocity.y',50)
                doTweenAlpha('memoryExeAlpha','memoryExe',0.5,6,'quartInOut')
               addLuaSprite('memoryExe',true)
            elseif v2 == '3' then
                doTweenZoom('gameZoom5','camGame',0.5,stepCrochet*0.008,'sineInOut')
            end
        elseif v1 == '8' then
            if v2 == '0' then
                doCamTween('bfX+500','bfY+50',1,'quadIn')
                doTweenZoom('gameZoom','camGame',2,1,'cubeIn')
                setProperty('red.x', getProperty('red.x')-350)
                setProperty('red.y', getProperty('red.y')-350)
                scaleObject('red',getProperty('red.scale.x')*1.6,getProperty('red.scale.y')*1.6)
            elseif v2 == '1' then
                cancelTween('gameZoom')
                setProperty('camGame.zoom',0.8)
                setProperty('camZooming',false)
               cameraFlash('game','FF0000',1)
               setProperty('red.alpha',1)
                setProperty('camHUD.alpha',0)
               setProperty('act4end.alpha',1)
                playAnim('act4end','anim',true)
            elseif v2 == '2' then
                doTweenAlpha('act4endalpha','act4end',0,3,'sineIn')
                doTweenX('act4endscalex','act4end.scale',0.6,3,'sineIn')
                doTweenY('act4endscaley','act4end.scale',0.6,3,'sineIn')
            elseif v2 == '3' then
                setProperty('camHUD.visible',true)
            elseif v2 == '4' then
                cameraFlash('hud','FFFFFF',0.5)
                setProperty('boyfriend.visible',true)
                setProperty('dad.visible',true)
               setProperty('gf.visible',true)
               removeLuaText('as5',true)
            end
        end
    end
end

function opponentNoteHit(id,data,type,sus)
    if type == 'Yoshi Note' or type == 'AS Bud Note' or type == 'All' then
        playAnim('yoshi',getProperty('singAnimations['..data..']'),true)
        setProperty('yoshi.holdTimer',0)
    elseif type == 'Omega' and (curSection == 552 or curSection == 551 or curSection == 550) then
        playAnim('omega',getProperty('singAnimations['..data..']'),true)
        setProperty('omega.holdTimer',0)
    end
end
function extraIcon(func,vars)
    if not hideHud then
        callScript('extra_scripts/extraIcon',func,vars)
    end
end
function addExtraIcon(t,i,p)
    extraIcon('addExtraIcon',{t,i,p})
end
function removeExtraIcon(tag,rFM)
    callScript('extra_scripts/extraIcon','removeExtraIcon',{tag,rFM})
end
function doCamTween(x,y,time,easing)
    callScript('scripts/cameraMoviment','doCamTween',{x,y,time,easing})
end
function camFade(cam,color,time,fadeIn)
    callScript('extra_scripts/camFade','camFade',{cam,color,time,fadeIn})
end

function setCamPos(x,y,target)
    callScript('scripts/cameraMoviment','setCamPos',{x,y,target})
end
function setOffs(ofs,target)
    callScript('scripts/cameraMoviment','setOffs',{ofs,target})
end
function setZoom(zoom,target)
    callScript('custom_events/Set Cam Zoom','setZoom',{zoom,target})
end

function onTweenCompleted(tag)
    if tag == 'gameZoom3' then
        doTweenZoom('gameZoom4','camGame',10,0.5,'quintIn')
    elseif tag == 'camHUDspegTween' then
        tweenHud(0,0.000001,'linear')
    elseif tag == '1UpDis' then
        cancelTween('1Up')
    elseif tag == 'memoryAlphaEnter' then
        doTweenAlpha('memoryAlphaExit','memory',0,2,'quartIn')
    elseif tag == 'gameZoom4' then
        setProperty('camGame.alpha',0.001)
    elseif tag == 'gameZoom5' then
        doTweenZoom('gameZoom6','camGame',0.85,stepCrochet*0.008,'circIn')
    elseif tag == 'act4introAlphaExit' then
        cancelTween('act4ScaleX')
        cancelTween('act4ScaleY')
        removeLuaSprite('act4intro',true)
    elseif 'starIconAngle' then
        starTweened = true
    end
end
function tweenHud(alpha,speed,easing)
    doTweenAlpha('timeBarAlpha','timeBar',alpha,speed,easing)
    doTweenAlpha('timeTxtAlpha','timeTxt',alpha,speed,easing)
    if version < '0.7' then
        doTweenAlpha('timeBarBGAlpha','timeBarBG',alpha,speed,easing)
    end
    if not hideHud then
        doTweenAlpha('scoreTxtAlpha','scoreTxt',alpha,speed,easing)
        doTweenAlpha('iconP1Alpha','iconP1',alpha,speed,easing)
--        doTweenAlpha('dadIconAlpha','dadIcon',alpha,speed,easing)
        doTweenAlpha('iconP2Alpha','iconP2',alpha,speed,easing)
        doTweenAlpha('healthBarAlpha','healthBar',alpha,speed,easing)
        if version < '0.7' then
            doTweenAlpha('healthBarBGAlpha','healthBarBG',alpha,speed,easing)
        end
    end
end
function finaleAlpha(a,t)
setProperty('boyfriend.alpha',a)
setProperty('gf.alpha',a)
setProperty('dad.alpha',a)
setProperty('act4pipe.alpha',a)
setProperty('act4pipe2.alpha',a)
end
function tweenFinal(a,t)
doTweenAlpha('bAlp','boyfriend',a,t,'linear')
doTweenAlpha('gfAlpha','gf',a,t,'linear')
doTweenAlpha('dadAlpha','dad',a,t,'linear')
doTweenAlpha('picoAlpha','pico',a,t,'linear')
doTweenAlpha('line','act4line',a,t,'linear')
end
function setPos(t,x,y)
setProperty(t..'.x',x)
setProperty(t..'.y',y)
end