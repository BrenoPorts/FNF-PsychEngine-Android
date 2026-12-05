local curState = nil
local precacheStages = true
ft = false
mimic = nil
local canOmega = false
local isAllStars = false
function onCreate()
if songName == 'All-Stars' then
    isAllStars = true
end
addLuaScript('extra_scripts/loadingStage')
addLuaScript('spegCharScript')
createStage(0)
end
function createStage(stage)
    if curState ~= stage then
        if stage == 0 then
            setProperty('gf.visible',true)
            makeLuaSprite('act1floor','mario/allfinal/act1/act1_floor',-2000,-885)
            addLuaSprite('act1floor',false)
            scaleObject('act1floor',7,7)
            setPos('dadGroup',-1170,130)
            setPos('boyfriendGroup',270,120)
            setPos('gfGroup',580,150)
        elseif stage == 1 then
            setProperty('gf.visible',false)
            makeLuaSprite('act2dadPipe','mario/allfinal/act2/act2_pipes_waryosh',-1800,1180)
            scaleObject('act2dadPipe',4.02,4.02)
            makeLuaSprite('act2gfPipe','mario/allfinal/act2/act2_pipes_lgbf',-1570,1150)
            scaleObject('act2gfPipe',4.02,4.02)
            makeLuaSprite('act2yoshiPipe','mario/allfinal/act2/act2_pipes_waryosh',-1420,1180)
            setProperty('act2yoshiPipe.flipX',true)
            scaleObject('act2yoshiPipe',4.02,4.02)
            callScript('spegCharScript','createChar',{'yoshi','y0shi',50,1850,false,false})
            makeLuaSprite('act2bfPipe','mario/allfinal/act2/act2_pipes_lgbf',-1830,300)
            scaleObject('act2bfPipe',4.8,4.8)
            setPos('dadGroup',-690,430)
            setPos('boyfriendGroup',-710,650)
            setPos('gfGroup',-750,400)
            setProperty('gf.y',4000)
            changeChar('bf_behind','lg2','omega')
            if not lowQuality then
                makeLuaSprite('act2bg','mario/allfinal/act2/TV1',-1500,-360)
                setScrollFactor('act2bg',0.2,0.2)
                scaleObject('act2bg',8.4,8.4)
                addLuaSprite('act2bg',false)
                makeLuaSprite('act2abyss','mario/allfinal/act2/ab',-1900,200)
                addLuaSprite('act2abyss',false)
                scaleObject('act2abyss',8,4)
                addLuaSprite('act2abyss',false)
                makeLuaSprite('act2pipes', 'mario/allfinal/act2/pip', -1500, 200)
                addLuaSprite('act2pipes',false)
                scaleObject('act2pipes',4,4)
                addLuaSprite('act2pipes',false)
                addLuaSprite('act2dadPipe',false)
                addLuaSprite('act2gfPipe',false)
                addLuaSprite('act2yoshiPipe',false)
                addLuaSprite('act2bfPipe',false)
                setObjectOrder('dadGroup',getObjectOrder('act2abyss'))
            else
                addLuaSprite('act2dadPipe',false)
                addLuaSprite('act2gfPipe',false)
                addLuaSprite('act2yoshiPipe',false)
                addLuaSprite('act2bfPipe',false)
                setObjectOrder('dadGroup',getObjectOrder('act2gfPipe')-1)
            end
            setObjectOrder('yoshi',getObjectOrder('boyfriendGroup')-1)
            setObjectOrder('act2bfPipe',getObjectOrder('boyfriendGroup')-1)
        elseif stage == 3 then
            setPos('dadGroup',100,100)
            setPos('boyfriendGroup',1170,250)
            setProperty('boyfriend.alpha',1)
            setProperty('gf.alpha',0)
            makeLuaSprite('bg','mario/MX/MXBG1_2',-500,630)
            addLuaSprite('bg')
            scaleObject('bg',4,4)
            makeLuaSprite('bg2','mario/MX/0',-1920,-1680)
            scaleObject('bg2',4,4)
            if not lowQuality then
                makeLuaSprite('light','mario/MX/MXBG1_3', -485, -1100)
                addLuaSprite('light',true)
                scaleObject('light',4,4)
                makeAnimatedLuaSprite('arbust','mario/MX/MX_BG_Assets_2',300,-320)
                setScrollFactor('arbust',0.8,0.8)
                addAnimationByPrefix('arbust','idle','BushIdle',24,true)
                addAnimationByPrefix('arbust','blink','BushBlink',24,true)
                addLuaSprite('arbust',false)
                scaleObject('arbust',4,4)
                makeAnimatedLuaSprite('clould','mario/MX/MX_BG_Assets_2',-400,-1230)
                setScrollFactor('clould',0.8,0.8)
                addAnimationByPrefix('clould','idle','Cloud')
                addLuaSprite('clould',false)
                scaleObject('clould',4,4)
                setProperty('arbust.alpha',0.001)
                setProperty('clould.alpha',0.001)
            end
            addLuaSprite('bg2')
            setProperty('bg2.alpha',0.00001)
            changeChar('picoCrouch',nil,'fakemario')
            makeLuaSprite('bbg',nil,0,0)
            setScrollFactor('bbg',0,0)
            makeGraphic('bbg',8840,5160,'000000')
            addLuaSprite('bbg',true)
            screenCenter('bbg', 'xy')
            setProperty('bbg.x',getProperty('bbg.x')-500)
            setProperty('bbg.y',getProperty('bbg.y')-500)
        elseif stage == 2 or stage == 5 or stage == 12 then
            if isAllStars then
                precacheImage('mario/allfinal/act4/Act_4_FINALE_Lightingmcqueen')
                precacheImage('mario/allfinal/act4/spotlight')
            end
            setObjectOrder('dad',getObjectOrder('boyfriendGroup')-1)
            setObjectOrder('dadGroup',getObjectOrder('boyfriendGroup')-1)
            if stage == 2 then
                setProperty('gf.alpha',1)
                changeChar('gf-mini-turned','bf-back-flip','mario_ultra2')
                setPos('dadGroup',-300,0)
                setPos('boyfriendGroup',420,-200)
                setPos('gfGroup',720,800)
                makeLuaSprite('act4pipe2','mario/allfinal/act4/bf pipe final',750,1500)
                scaleObject('act4pipe2',4.4,4.4)
                addLuaSprite('act4pipe2',false)
                makeLuaSprite('act4pipe','mario/allfinal/act4/bf pipe final',500,500)
                scaleObject('act4pipe',4.4,4.4)
               addLuaSprite('act4pipe',false)
            elseif stage == 12 then
                makeLuaSprite('act4TV','mario/TV2',-400,-240)
                setScrollFactor('act4TV',0.2,0.2)
                scaleObject('act4TV',3.5,3.5)
                addLuaSprite('act4TV',false)
                changeChar('gf-turned','bf-back-flip','mario_ultra2')
                setProperty('gf.alpha',0)
                setPos('dadGroup',-300,0)
                setPos('boyfriendGroup',420,-200)
                setPos('gfGroup',720,-200)
                makeLuaSprite('act4pipe3','mario/allfinal/act4/bf pipe final',1000,500)
                scaleObject('act4pipe3',4.4,4.4)
                addLuaSprite('act4pipe3',false)
                makeLuaSprite('act4pipe2','mario/allfinal/act4/bf pipe final',750,500)
                scaleObject('act4pipe2',4.4,4.4)
                addLuaSprite('act4pipe2',false)
                makeLuaSprite('act4pipe','mario/allfinal/act4/bf pipe final',500,500)
                scaleObject('act4pipe',4.4,4.4)
               addLuaSprite('act4pipe',false)
               callScript('spegCharScript','createChar',{'pico','act4Pico',1130,345,true,false})
                setProperty('pico.alpha',0.0001)
                setProperty('act4pipe3.alpha',0.0001)
            end
        elseif stage == 10 then
            setProperty('dad.alpha',0)
            setProperty('gf.alpha',1)
            makeLuaSprite('act4spotlight','mario/allfinal/act4/spotlight',-620,-70)
            scaleObject('act4spotlight',16.1,17.5)
            setProperty('act4spotlight.alpha',0.3)
           addLuaSprite('act4spotlight',true)
            makeLuaSprite('act4spotlight2','mario/allfinal/act4/spotlight',420,-70)
            scaleObject('act4spotlight2',16.1,17.5)
            setProperty('act4spotlight2.alpha',0.3)
            addLuaSprite('act4spotlight2',true)
            makeLuaSprite('act4spotlight3','mario/allfinal/act4/spotlight',-670,-370)
            scaleObject('act4spotlight3',24.15,26.25)
            setProperty('act4spotlight3.alpha',0.001)
            addLuaSprite('act4spotlight3',true)
            makeAnimatedLuaSprite('act4BfPipe','characters/Act_4_secondperspective',300,795)
            addAnimationByPrefix('act4BfPipe','pipe','pipe',0,false)
            scaleObject('act4BfPipe',4,4)
            addLuaSprite('act4BfPipe')
            makeAnimatedLuaSprite('act4BfPipe2','characters/Act_4_secondperspective',1400,795)
            addAnimationByPrefix('act4BfPipe2','pipe','pipe',0,false)
            scaleObject('act4BfPipe2',4,4)
            addLuaSprite('act4BfPipe2')
            setPos('gfGroup',1470,150)
            setPos('boyfriendGroup',420,100)
            changeChar('bf_ultrafinale2','gfplayable',nil)
            setPos('gf.scale',getProperty('gf.scale.x')*1.2,getProperty('gf.scale.y')*1.2)
            setObjectOrder('bbg',9999999)
        elseif stage == 7 then
            setProperty('defaultCamZoom',1.1)
            setPos('dadGroup',-220,0)
            makeAnimatedLuaSprite('act4line','mario/allfinal/act4/Act_4_FINALE_Lightingmcqueen',-60,0)
            addAnimationByPrefix('act4line','anim','line',24,true)
            scaleObject('act4line',8,8)
            addLuaSprite('act4line',true)
            setPos('boyfriendGroup',350,50)
            setPos('gfGroup',300,-150)
            changeChar('bfalt','act4gf','mario_ultra3')
            triggerEvent('Change Extra Character','pico','pico-player')
            setPos('pico',880,500)
            setProperty('bbg.visible',true)
            setObjectOrder('pico',getObjectOrder('boyfriendGroup')-1)
            setObjectOrder('bbg',getObjectOrder('act4line')+10)
            setProperty('bbg.alpha',0.000001)

            setPos('act4TV',getProperty('act4TV.x')+100,getProperty('act4TV.y')+150)

            makeAnimatedLuaSprite('nesStatic','modstuff/static',-200,-200)
            addAnimationByPrefix('nesStatic','anim','static play',24,true)
            setObjectCamera('nesStatic','hud')
            setProperty('nesStatic.alpha',0.00001)
            addLuaSprite('nesStatic',false)
            scaleObject('nesStatic',16,16)
            setProperty('nesStatic.antialiasing', false)
            setObjectOrder("nesStatic", getObjectOrder('uiGroup')-3)
            makeLuaSprite("end",lowQuality and 'exitGOD' or 'exitadaGOD')
            setObjectCamera("end", 'hud')
            addLuaSprite("end", false)
            scaleObject("end",lowQuality and 4 or 0.62,lowQuality and 4 or 0.62)
            screenCenter("end", 'xy')
            setProperty('end.visible',false)
            setObjectOrder("end", getObjectOrder('uiGroup')-3)
        end
        curState = stage
    end
end
function removeStage(stage,destroy)
    if destroy ~= false then
        destroy = true
    end
    if stage == 0 then
        removeLuaSprite('act1floor',destroy)
    elseif stage == 1 or stage == 99 then
        removeLuaSprite('act2bg',destroy)
        if not lowQuality then
            removeLuaSprite('act2pipefar',destroy)
        end
        removeLuaSprite('act2abyss',destroy)
        removeLuaSprite('act2pipes',destroy)
        removeLuaSprite('act2bfPipe',destroy)

        cancelTween('act2frontalpha')
        removeLuaSprite('act2front',destroy)

        cancelTween('act2dadPipeY')
       removeLuaSprite('act2dadPipe',destroy)
        cancelTween('act2gfPipeY')
        removeLuaSprite('act2gfPipe',destroy)

        cancelTween('act2yoshiPipeY')
        removeLuaSprite('act2yoshiPipe',destroy)
    elseif stage == 3 then
        removeLuaSprite('bg',destroy)
        removeLuaSprite('bg2',destroy)
        memory('MX/MXBG1_2')
        if not lowQuality then
            for i, oba in pairs({'arbust','clould','light'}) do
                removeLuaSprite(oba,destroy)
            end
        else
            memory('MX/MXBG1_3')
        end
    elseif stage == 2 or stage == 5 then
        removeLuaSprite('act4pipe',destroy)
        removeLuaSprite('act4pipe2',destroy)
        if stage == 5 then
            removeLuaSprite('act4pipe3',destroy)
            memory('allfinal/act4/bf pipe final')
        end
    elseif stage == 4 then
        cancelTween('act4spotlightAlpha')
        removeLuaSprite('act4BfPipe',destroy)
       removeLuaSprite('act4BfPipe2',destroy)
        removeLuaSprite('act4spotlight',destroy)
        removeLuaSprite('act4spotlight2',destroy)
        removeLuaSprite('act4spotlight3',destroy)
    end
    if stage < 2 then 
        callScript('scripts/optimization','optimizeStage',{'allfinal',stage})
    end
end
function mimicStage(stag)
    triggerEvent('flash','game','')
    if stag == 1 then --all stars act 2
        if not lowQuality then
            makeLuaSprite('act2bg','mario/allfinal/act2/TV1',-1500,-360)
            setScrollFactor('act2bg',0.2,0.2)
            scaleObject('act2bg',8.4,8.4)
            addLuaSprite('act2bg',false)
            makeLuaSprite('act2abyss','mario/allfinal/act2/ab',-1900,200)
            addLuaSprite('act2abyss',false)
            scaleObject('act2abyss',8,4)
            addLuaSprite('act2abyss',false)
            makeLuaSprite('act2pipes', 'mario/allfinal/act2/pip', -1500, 200)
            addLuaSprite('act2pipes',false)
            scaleObject('act2pipes',4,4)
            addLuaSprite('act2pipes',false)
        end
        makeLuaSprite('act2dadPipe','mario/allfinal/act2/act2_pipes_waryosh',-1800,1180)
        addLuaSprite('act2dadPipe',false)
        scaleObject('act2dadPipe',4.02,4.02)
        makeLuaSprite('act2gfPipe','mario/allfinal/act2/act2_pipes_lgbf',-1570,1150)
        scaleObject('act2gfPipe',4.02,4.02)
        addLuaSprite('act2gfPipe',false)
        makeLuaSprite('act2yoshiPipe','mario/allfinal/act2/act2_pipes_waryosh',-1420,1180)
        setProperty('act2yoshiPipe.flipX',true)
        scaleObject('act2yoshiPipe',4.02,4.02)
        addLuaSprite('act2yoshiPipe',false)
        callScript('spegCharScript','createChar',{'yoshi','y0shi',50,1850,false,false})
        callScript('spegCharScript','createChar',{'omega','omega',-560,720,false,false})
        makeLuaSprite('act2bfPipe','mario/allfinal/act2/act2_pipes_lgbf',-1830,300)
        scaleObject('act2bfPipe',4.8,4.8)
        addLuaSprite('act2bfPipe',false)
        setPos('dadGroup',-690,430)
        setPos('boyfriendGroup',-580,650)
        setPos('gfGroup',-750,400)
        setProperty('gf.y',4000)
        setObjectOrder('act2gfPipe',getObjectOrder('dadGroup')+1)
        setObjectOrder('gfGroup',getObjectOrder('act2gfPipe')+1)
        setObjectOrder('act2bfPipe',getObjectOrder('gfGroup')+1)
        setObjectOrder('boyfriendGroup',getObjectOrder('act2bfPipe')+1)
        changeChar('bf_behind','lg2','no')
        loadGraphic('iconP2','icons/icon-omega',150,150)
        addAnimation('iconP2','anim',{0,1},0,false)
        setObjectOrder('yoshi',getObjectOrder('boyfriendGroup')-1)
        setObjectOrder('act2bfPipe',getObjectOrder('boyfriendGroup')-1)
        triggerEvent('Change Extra Character','pico','gf-perspective')
        for i,bu in pairs({'act4pipe3','act4pipe2','act4pipe','act4TV','gf','dad'}) do
            setProperty(bu..'.alpha',0.0001)
        end
        setProperty('pico.alpha',1)
        setProperty('pico.visible',true)
        setPos('pico',-790,910)
        setObjectOrder('pico',getObjectOrder('boyfriendGroup')+1)
        setObjectOrder('omega',getObjectOrder('act2gfPipe')-1)
        setObjectOrder('dadGroup',getObjectOrder('yoshi')+1)
    elseif stag == 2 then --so cool
        setProperty('cameraSpeed',9999)
        for i,bu in pairs({'act2dadPipe','act2gfPipe','act2yoshiPipe','act2bfPipe'}) do
            removeLuaSprite(bu,true)
        end
        setProperty('gf.alpha',0.0001)
        setProperty('pico.alpha',0.0001)
        callScript('spegCharScript','removeCharacter',{'yoshi'})
        makeAnimatedLuaSprite('facecambg','mario/real/facecam bg',1340,not downscroll and 645 or 50)
        addAnimationByPrefix('facecambg','0','facecam bg left',0,false)
        addAnimationByPrefix('facecambg','1','facecam bg down',0,false)
        addAnimationByPrefix('facecambg','2','facecam bg up',0,false)
        addAnimationByPrefix('facecambg','3','facecam bg right',0,false)
        scaleObject('facecambg',4,4)
        if not lowQuality then
            removeLuaSprite('act2bg')
            removeLuaSprite('act2abyss')
            removeLuaSprite('act2pipes')
            makeLuaSprite('m1','mario/real/direct bg red',0,0)
            addLuaSprite('m1')
            scaleObject('m1',4,4)
            addLuaSprite('facecambg',false)
            makeLuaSprite('bgcam','mario/real/facecam border',1340,50)
            setProperty('bgcam.flipY',not downscroll)
            addLuaSprite('bgcam',false)
            scaleObject('bgcam',4,4)
        else
            addLuaSprite('facecambg',false)
        end
        changeChar('pico-chris','no','chris-pratt')
        setPos('dadGroup',500,100)
        setPos('boyfriendGroup',1357,(downscroll and -252 or 331)-5)
        for i,ch in pairs({'bf_behind','omega','lg2','w4r'}) do
            --memCh(ch)
        end
    elseif stag == 3 then --grandad
        if not lowQuality then
            for i,bg in pairs({'bgcam','m1'}) do
                removeLuaSprite(bg,true)
            end
            memory('Real/direct bg red')
            memory('Real/facecam border')
        end
        removeLuaSprite('facecambg')
        memory('Real/facecam bg')
        makeLuaSprite('m2',nil,-1000,-1000)
        makeGraphic('m2',screenWidth,screenHeight,'155FD9')
        scaleObject('m2',4,4)
        setScrollFactor('m2',0,0)
        addLuaSprite('m2',false)
        changeChar('gfpl',nil,'grand')
        for i,ch in pairs({'pico-chris','chris-pratt'}) do
            memCh(ch)
        end
        setPos('boyfriendGroup',1270,310)
        setPos('dadGroup',-200,280)
        setProperty('cameraSpeed',1)
    elseif stag == 4 then --somari
        setProperty('cameraSpeed',99999)
        removeLuaSprite('m2')
        makeLuaSprite('m3','mario/Somari/somari_stag1',370,322)
        setProperty('m3.antialiasing',false)
        scaleObject('m3',4,4)
        addLuaSprite('m3')
        makeLuaSprite('platform','mario/Somari/platform',923,593)
        setProperty('platform.antialiasing',false)
        scaleObject('platform',4,4)
        if not lowQuality then
            makeAnimatedLuaSprite('bgstars','mario/Somari/bgstars',370,322)
            addAnimationByPrefix('bgstars','stars','bgstars flash',5,true)
            setProperty('bgstars.velocity.x',-20)
            setProperty('bgstars.antialiasing',false)
            scaleObject('bgstars',4,4)
            addLuaSprite('bgstars')
            makeAnimatedLuaSprite('bgCity','mario/Somari/buildings_papu',370,320)
            addAnimationByPrefix('bgCity','anim','buildings papu color',1,true)
            setProperty('bgCity.antialiasing',false)
            scaleObject('bgCity',4,4)
            addLuaSprite('bgCity')
        end
        addLuaSprite('platform')
        setPos('boyfriendGroup',939,152)
        setPos('dadGroup',603,118)
        setPos('gfGroup',433,118)
        changeChar('pikafriend','ihy-pixel','somari')
        memCh('grand')
    elseif stag == 5 then --ihy
        setProperty('cameraSpeed',1)
        if not lowQuality then
            removeLuaSprite('bgCity',true)
            removeLuaSprite('bgstars',true)
            memory('Somari/bgstars')
            memory('Somari/buildings_papu')
        end
        removeLuaSprite('platform')
        removeLuaSprite('m3')
        memory('Somari/somari_stag1')
        memory('Somari/platform')
        makeLuaSprite('m4','mario/IHY/bg',-1500,-700)
        addLuaSprite('m4',false)
        scaleObject('m4',4,4)
        if not lowQuality then
            makeLuaSprite('lavaLight','mario/IHY/asset_deg',-100,300)
            scaleObject('lavaLight',9.2,9.2)
            setScrollFactor('lavaLight',0,0)
            addLuaSprite('lavaLight',true)
        end
        changeChar('gfpl','no','luigi-ihy-new2')
        for i,ch in pairs({'pikafriend','ihy-pixel','somari'}) do
            memCh(ch)
        end
        setProperty('gf.alpha',0.00001)
        setPos('boyfriendGroup',870,60)
        setPos('dadGroup',-200,-100)
    elseif stag == 6 then --alone
        removeLuaSprite('m4')
        memory('bg')
        if not lowQuality then
            removeLuaSprite('lavaLight',true)
            memory('IHY/asset_deg')
        end
        if not lowQuality then
            makeLuaSprite('bg5','mario/LuigiBeta/BackBG',-1200,-850)
            setScrollFactor('bg5',0.8,0.8)
            addLuaSprite('bg5',false)
            scaleObject('bg5',4,4)
            makeAnimatedLuaSprite('fireLeft','mario/LuigiBeta/Alone_Fire',-320,-625)
            addAnimationByPrefix('fireLeft','anim','fire',24,true)
            addLuaSprite('fireLeft',false)
            makeAnimatedLuaSprite('fireRight','mario/LuigiBeta/Alone_Fire',1270,-625)
            addAnimationByPrefix('fireRight','anim','fire',24,true)
            addLuaSprite('fireRight',false)
        end
        makeLuaSprite('bgFront','mario/LuigiBeta/FrontBG',-1200,-850)
        addLuaSprite('bgFront',false)
        scaleObject('bgFront',4,4)
        changeChar('bfalt','pico-player','betanew')
        memCh('luigi-ihy-new2')
        unf('gf')
        setPos('boyfriendGroup',920,100)
        setPos('gfGroup',870,150)
        setPos('dadGroup',70,100)
        setProperty('gf.alpha',1)
        setProperty('gf.visible',true)
    elseif stag == 7 then --apparition
        if not lowQuality then
            removeLuaSprite('bg5',true)
            removeLuaSprite('fireLeft',true)
            removeLuaSprite('fireRight',true)
            for g,img in pairs({'BackBG','Alone_Fire'}) do
                memory('LuigiBeta/'..img)
            end
        end
        removeLuaSprite('bgFront',true)
        memory('LuigiBeta/FrontBG')
        if not lowQuality then
            makeAnimatedLuaSprite('m6','mario/Wario/wea_mala_ctm',-480,-400)
            addAnimationByPrefix('m6','anim','fondo instancia 1',24,true)
            scaleObject('m6',9.6,9.6)
            addLuaSprite('m6',false)
        end
        changeChar('bfrunv2','no','wariov2')
        memCh('betanew')
        setPos('boyfriendGroup',470,190)
        setPos('dadGroup',180,-400)
    elseif stag == 8 then --turmoil
        if not lowQuality then
            removeLuaSprite('m6',true)
            memory('Wario/wea_mala_ctm')
            makeLuaSprite('vignette','modstuff/126',0,0)
            setObjectCamera('vignette','hud')
            addLuaSprite('vignette',false)
            scaleObject('vignette',4,4)
        end
        makeLuaSprite('m7','mario/Turmoil/bg',-1300,-750)
        addLuaSprite('m7',false)
        scaleObject('m7',4,4)
        changeChar('gfpl',nil,'turmoil1')
        memCh('bfrunv2')
        memCh('wariov2')
        setObjectOrder('dadGroup',getObjectOrder('boyfriendGroup')+1)
        setPos('dadGroup',-100,130)
        setPos('boyfriendGroup',870,120)
    elseif stag == 9 then --coronation
        callScript('scripts/optimization','removeFromMemory',{'characters/apparitionbf/BFRUNNING_backlegs',true})
        callScript('scripts/optimization','removeFromMemory',{'characters/apparitionbf/BFRUNNING_frontlegs',true})
        if not lowQuality then
            removeLuaSprite('vignette')
        end
        removeLuaSprite('m7',true)
        memory('Turmoil/bg')
        setObjectOrder('boyfriendGroup',getObjectOrder('dadGroup')+1)
        makeLuaSprite('m8','mario/Coronation/bg',-1600,-800)
        addLuaSprite('m8',false)
        scaleObject('m8',4.8,4.8)
        changeChar(nil,nil,'peachthe')
        memCh('turmoil1')
        setPos('boyfriendGroup',870,250)
        setPos('dadGroup',100,-200)
    elseif stag == 10 then --bad day
        removeLuaSprite('m8',true)
        memory('Coronation/bg')
        makeLuaSprite('m9','mario/BadMario/lumpyCompleted',-155,-85)
        addLuaSprite('m9',false)
        scaleObject('m9',2.8,2.8)
        changeChar('bfnew','gfplayable','badmario')
        triggerEvent('Change Extra Character','pico','pico-player')
        memCh('peachthe')
        setPos('boyfriendGroup',570,50)
        setPos('dadGroup',90,-190)
        setPos('gfGroup',830,50)
        setPos('pico',480,450)
    elseif stag == 11 then --day out
        removeLuaSprite('m9',true)
        memory('BadMario/lumpyCompleted')
        makeLuaSprite('wall','mario/cityout/buildingSide',-950,-450)
        scaleObject('wall',4,4)
        if not lowQuality then
            makeLuaSprite('m10','mario/cityout/skyL',-200,-1000)
            scaleObject('m10',3.2,3.2)
            addLuaSprite('m10',false)
            makeLuaSprite('build','mario/cityout/backBG',600,-540)
            setScrollFactor('build',0.9,0.9)
            addLuaSprite('build',false)
            scaleObject('build',4,4)
            addLuaSprite('wall',false)
            makeLuaSprite('overlay','mario/cityout/Overlay All',-800,-550)
            scaleObject('overlay',4.8,4.8)
            setScrollFactor('overlay',1.2,1.2)
            addLuaSprite('overlay',true)
        else
            addLuaSprite('wall',false)
        end
        changeChar('no','luigi-ldo','mario-ldo')
        setProperty('pico.x',9999999)
        memCh('badmario')
        setPos('dadGroup',400,130)
        setPos('gfGroup',720,130)
    elseif stag == 12 then --dictator
        if not lowQuality then
            for i,bg in pairs({'m10','build','overlay'}) do
                removeLuaSprite(bg,true)
            end
            for g,img in pairs({'skyL','BackBG','Overlay All'}) do
                memory('cityout/'..img)
            end
        end
        removeLuaSprite('wall',true)
        memory('cityout/buildingSide')
        changeChar('no','no','secretmario')
        memCh('luigi-ldo')
        memCh('mario-ldo')
        makeLuaSprite('m11','mario/secret/bg',-1300,-600)
        addLuaSprite('m11',false)
        scaleObject('m11',4,4)
        setPos('dadGroup',-50,200)
    elseif stag == 13 then --no hope
        removeLuaSprite('m11',true)
        memory('secret/bg')
        makeLuaSprite('m12','mario/star/bg',-900,-930)
        scaleObject('m12',4,4)
        addLuaSprite('m12',false)
        changeChar('bfnew','gfplayable','devilmario')
        memCh('secretmario')
        memCh('secretmario-dialogue')
        setPos('boyfriendGroup',1250,160)
        setPos('gfGroup',1540,130)
        setPos('dadGroup',150,235)
        if not lowQuality then
            makeLuaSprite('front','mario/star/LADRILLOS',-1300,-1150)
            scaleObject('front',4.8,4.8)
            setScrollFactor('front',1.5,1.5)
            addLuaSprite('front',true)
        end
        setProperty('pico.alpha',1)
        setProperty('pico.visible',true)
        setObjectOrder('pico',getObjectOrder('boyfriendGroup')-1)
        setPos('pico',1200,540)
    elseif stag == 14 then --racetraitors
        removeLuaSprite('m12',true)
        memory('star/bg')
        if not lowQuality then
            removeLuaSprite('front',true)
            memory('star/LADRILLOS')
        end
        changeChar('no','no','race')
        memCh('devilmario')
        setPos('dadGroup',350,150)
        if not lowQuality then
            makeLuaSprite('m13','mario/Races/Race_Mario_BG2',-100,-50)
            setScrollFactor('m13',0.5,0.5)
            scaleObject('m13')
            addLuaSprite('m13',false)
            makeLuaSprite('bgColuna','mario/Races/Race_Mario_BG3',-400,-150)
            setScrollFactor('bgColuna',0.9,0.9)
            addLuaSprite('bgColuna',false)
            scaleObject('bgColuna',4,4)
            makeAnimatedLuaSprite('race','mario/Races/Race_Mario_BG1',300,230)
            addAnimationByPrefix('race','anim','Ground',24,true)
            scaleObject('race',5.2,5.2)
            setPos('race.offset',0,0)
            setScrollFactor('race',0.5,0.5)
            addLuaSprite('race',false)
        end
        triggerEvent('Change Extra Character','pico','no')

        --after bpm change
    elseif stag == 15 then --gb
        canBeat = true
        makeLuaSprite('m14','mario/EXE2/bg',-500,-250)
        scaleObject('m14',6,6)
        setProperty('m14.antialiasing',false)
        addLuaSprite('m14',false)
        changeChar('bfgbv2','no','gbv2evil')
        for i,obj in pairs({'act4TV','act4line','gf','pico'}) do
            setProperty(obj..'.alpha',0.0001)
        end
        setPos('boyfriendGroup',869,133)
        setPos('dadGroup',-21,103)
    elseif stag == 16 then --no party (aca estuvo manu)
        removeLuaSprite('m14',true)
        memory('EXE2/bg')
        changeChar('djgf',nil,'djmario')
        memCh('gbv2evil')
        setPos('boyfriendGroup', 350,downscroll and -120 or 200)
        setPos('dadGroup', 20,downscroll and -350 or 0)
        if not lowQuality then
            for bgs = 0,1 do
                makeLuaSprite('dadBG','mario/piracy/HallyBG2',-46,downscroll and 0 or 300)
                scaleObject('dadBG',6.4,6.4)
                updateHitbox('dadBG')
                setScrollFactor('dadBG',0,0)
                addLuaSprite('dadBG',false)
                setProperty('bgbottom'..bgs..'.velocity.x',30)
                makeLuaSprite('bfBG'..bgs,'mario/piracy/HallyBG4',300,(-296*1.4*bgs)+(downscroll and 0 or 300))
                scaleObject('bfBG'..bgs,5.6,5.6)
                setProperty('bfBG'..bgs..'.velocity.y',10)
                addLuaSprite('bfBG'..bgs, false)
                makeLuaSprite('bgGradiant','mario/piracy/HallyBG3', 300, -130)
                scaleObject('bgGradiant',4,20)
                setProperty('bgGradiant.alpha',0.9)
                addLuaSprite('bgGradiant',false)
                setObjectOrder("bgGradiant", getObjectOrder('boyfriendGroup')-1)
                makeLuaSprite('bgbottom'..bgs,'mario/piracy/bgbottom',120 - (248*2*bgs),not downscroll and -30 or screenHeight/2-30)
                scaleObject('bgbottom'..bgs,7.8,7.8)
                addLuaSprite('bgbottom'..bgs, true)
                addLuaSprite('bgbottom'..bgs..'.alpha', 0)
                setObjectOrder('dadGroup',getObjectOrder('dadBG')+1)
            end
        end
        for strums = 0,3 do
            setPropertyFromGroup('opponentStrums',strums,'alpha',0)
            setPropertyFromGroup('playerStrums',strums,'x',412+(112*strums))
        end
        runHaxeCode([[game.camGame.width = 500; game.camGame.x = FlxG.width/2.0 - 250; return;]])
    elseif stag == 17 then --paranoia
        runHaxeCode([[game.camGame.width = FlxG.width ; game.camGame.x = 0; return;]])
        for strums = 0,3 do
            setPropertyFromGroup('opponentStrums',strums,'alpha',middlescroll and 0.35 or 1)
            setPropertyFromGroup('playerStrums',strums,'x',(middlescroll and 412 or 732)+(112*strums))
        end
        if not lowQuality then
            for i,bg in pairs({'bgbottom0','bgbottom1','bfBG0','bfBG1','dadBG','bgGrad','bfBar','dadBar','bgGradiant'}) do
                removeLuaSprite(bg,true)
            end
            for g,img in pairs({'bgbottom','HallyBG2','HallyBG4','HallyBG1','bar','HallyBG3'}) do
                memory('piracy/'..img)
            end
            makeLuaSprite('headBG','mario/virtual/headbg',-700,-400)
            setScrollFactor('headBG',0,0)
            scaleObject('headBG',2.8,2.8)
            addLuaSprite('headBG',false)
            setProperty('headBG.alpha',0.3)
        end
        changeChar('piconoia',nil,'mrv2')
        setPos('boyfriendGroup',1300,250)
        setPos('dadGroup',-200,-130)
    elseif stag == 18 then --overdue
        memCh('djmario')
        changeChar('pico-player',nil,'luigi-toolate')
        memCh('mrv2')
        memCh('piconoia')
        if not lowQuality then
            removeLuaSprite('headBG',true)
            memory('virtual/headbg')
            makeLuaSprite('Road','mario/TooLateBG/bg',-1400,-550)
            addLuaSprite('Road',false)
            scaleObject('Road',4,4)
            makeLuaSprite('FrontTress','mario/TooLateBG/Foreground Trees',-1650,-540)
            setScrollFactor('FrontTress',1.2,1)
            scaleObject('FrontTress',4.08,4.08)
            addLuaSprite('FrontTress',true)
        end
        setPos('boyfriendGroup',1350,lowQuality and 370 or 130)
        setPos('dadGroup',-200,100)
    elseif stag == 19 then --mx
        if not lowQuality then
            removeLuaSprite('Road',true)
            removeLuaSprite('FrontTress',true)
            memory('TooLateBG/bg')
            memory('TooLateBG/Foreground Trees')
            makeAnimatedLuaSprite('arbust','mario/MX/MX_BG_Assets_2',300,-320)
            setScrollFactor('arbust',0.8,0.8)
            addAnimationByPrefix('arbust','idle','BushIdle',24,true)
            addAnimationByPrefix('arbust','blink','BushBlink',24,true)
            addLuaSprite('arbust',false)
            scaleObject('arbust',4,4)
            makeAnimatedLuaSprite('clould','mario/MX/MX_BG_Assets_2',-400,-1230)
            setScrollFactor('clould',0.8,0.8)
            addAnimationByPrefix('clould','idle','Cloud')
            addLuaSprite('clould',false)
            scaleObject('clould',4,4)
            makeLuaSprite('bg2','mario/MX/0',-1920,-1680)
            scaleObject('bg2',4,4)
            addLuaSprite('bg2')
        end
        changeChar('gfpl',nil,'mxV2')
        memCh('luigi-toolate')
        setPos('boyfriendGroup',1180,190)
        setPos('dadGroup',-375,-100)
    elseif stag == 20 then --promo
        memory('MX/0')
        removeLuaSprite('bg2')
        changeChar('bfalt',nil,'stanley')
        setProperty('boyfriend.alpha',0.0001)
        memCh('luigi-toolate')
        if not lowQuality then
            memory('MX/MX_BG_Assets_2')
            memory('MX/MXBG1_3')
            removeLuaSprite('clould')
            removeLuaSprite('arbust')
            makeAnimatedLuaSprite('lg','mario/promo/promo_luigi',200,275)
            addAnimationByPrefix('lg','danceLeft','luigi idle left',24,false)
            addAnimationByPrefix('lg','danceRight','luigi idle right',24,false)
            scaleObject('lg',4,4)
            addLuaSprite('lg',false)
            makeAnimatedLuaSprite('peach','mario/promo/promo_peach',1225,225)
            addAnimationByPrefix('peach','danceLeft','peach idle left',24,false)
            addAnimationByPrefix('peach','danceRight','peach idle right',24,false)
            scaleObject('peach',4,4)
            addLuaSprite('peach',false)
            makeLuaSprite('darkFloor','mario/promo/wood floor',600,800)
            scaleObject('darkFloor',4,4)
            addLuaSprite('darkFloor',false)
        end
        setPos('dadGroup',300,65)
    elseif stag == 21 then --the end
        makeLuaSprite('m20','mario/costume/bg',-1200,-770)
        addLuaSprite('m20',false)
        scaleObject('m20',4,4)
        if not lowQuality then
            for i, bg in pairs({'lg','peach','darkFloor'}) do
                removeLuaSprite(bg,true)
            end
            for g,img in pairs({'promo_luigi','promo_peach','wood floor'}) do
                memory('promo/'..img,true)
            end
            makeLuaSprite('lamp','mario/costume/fg',-1200,-770)
            addLuaSprite('lamp',true)
            scaleObject('lamp',4,4)
        end
        changeChar('gfend',nil,'costume')
        setProperty('boyfriend.alpha',1)
        memCh('stanley')
        setPos('dadGroup',-70,-275)
        setPos('boyfriendGroup',870,120)
    elseif stag == 22 then --abandoned
        removeLuaSprite('m20')
        memory('costume/bg')
        if not lowQuality then
            removeLuaSprite('lamp')
            memory('costume/fg')
            makeLuaSprite('m21','mario/abandoned/bg',-800,-620)
            scaleObject('m21',3,3)
            addLuaSprite('m21',false)
        end
        changeChar('bfalt','act4gf','luigi_fountain')
        memCh('costume')
        memCh('gfend')
        setProperty('boyfriend.alpha',0.0001)
        setProperty('gf.alpha',0.0001)
        setPos('dadGroup',300,60)
    elseif stag == 23 then --unbeatable
        changeChar(nil,nil,'mrSYS')
        memCh('luigi_fountain')
        if not lowQuality then
            removeLuaSprite('m21',true)
            memory('abandoned/bg',true)
            makeLuaSprite('bgNes','mario/bars',-1700,-1500)
            scaleObject('bgNes',6.4,12)
            setProperty('bgNes.antialiasing',false)
            addLuaSprite('bgNes',false)
            doTweenAngle('stageBG1','bgNes',-35,4,'linear')
        end
        setPos('dadGroup',400,100)
    elseif stag == 24 then --delete unbeat
        if not lowQuality then
            for i = 1,11 do
                cancelTween('stageBG'..i)
            end
            removeLuaSprite('bgNes',true)
            memory('bars',true)
        end
        for g, obj in pairs({'boyfriend','gf','act4TV','act4line'}) do
            setProperty(obj..'.alpha',1)
        end
        changeChar(nil,nil,'mario_ultra3')
        triggerEvent('Change Extra Character','pico','pico-player')
        memCh('mrSYS')
        setPos('pico',880,470)
        setObjectOrder('act4line',99999)
        setPos('dadGroup',-220,0)
        setPos('boyfriendGroup',350,50)
        setPos('gfGroup',300,-150)
        setObjectOrder('pico',getObjectOrder('gfGroup')+1)
    elseif stag == 25 then --delete race
        memCh('race')
        memCh('racet3')
        if not lowQuality then
            for i,bg in pairs({'bgColuna','race','m13'}) do
                removeLuaSprite(bg,true)
            end
            for g = 1,3 do
                memory('Races/Race_Mario_BG'..g)
            end
        end
        for i,bu in pairs({'act4pipe3','act4pipe2','act4pipe','act4TV','gf','dad','pico'}) do
            setProperty(bu..'.alpha',1)
            setProperty(bu..'.visible',true)
        end
        changeChar('gf-turned','bf-back-flip','mario_ultra2')
        setPos('dadGroup',-300,0)
        setPos('boyfriendGroup',420,-200)
        setPos('gf',760,350)
        triggerEvent('Change Extra Character','pico','act4Pico')
        setPos('pico',1130,345)
        loadGraphic('gfIcon','icons/icon-gf',150,150)
    end
    mimic = stag
end
canBeat = false
rot = 3.5
function onEvent(name,v1,v2)
    if name == 'end' then
        setProperty('end.visible', true)
        cameraFlash('hud','ffffff',1)

        scaleObject('end',lowQuality and 5.2 or 0.8,lowQuality and 5.2 or 0.8)
        startTween('endFlas','end.scale',{x = lowQuality and 4 or 0.67, y = lowQuality and 4 or 0.67},0.5, {ease = 'sineOut'})
        screenCenter("end", 'xy')
    end
    if name == 'setObjOrd' then
        setObjectOrder('act4line',999999)
    elseif name == 'MimicEvent' then
        if v1 == '5' then
            if not lowQuality then
                setProperty('headBG.y',-450)
                setProperty('headBG.alpha',1)
                doTweenY('headBGY','headBG',getProperty('headBG.y')+50,stepCrochet*0.004,'circOut')
                doTweenAlpha('headBGalpha','headBG',0.3,stepCrochet*0.004,'circOut')
            end
        elseif v1 == '6' then
            canBeat = false
        elseif v1 == '6.5' then
            canBeat = true
        elseif v1 == '6.6' then
            rot = -rot
            for i,cams in pairs({'camHUD','camGame'}) do
                setProperty(cams..'.angle',rot)
                doTweenAngle(cams..'AngleThing',cams,0,0.3,'sineOut')
            end
        end
    elseif name == 'Triggers All Stars' then
        if v1 == 'jajaMx' then
            changeChar(nil,nil,'mxV2')
            setPos('dadGroup',-375,getProperty('dadGroup.y')-200)
            removeLuaSprite('bg',true)
            removeLuaSprite('light',true)
            setProperty('bg2.alpha',1)
            if not lowQuality then
                setProperty('clould.alpha',1)
                setProperty('arbust.alpha',1)
            end
        elseif v1 == 'static' then
            vals = stringSplit(v2,',')
            doTweenAlpha('staticAlpha','nesStatic',vals[1],vals[2],'linear')
        elseif v1 == '9' then
            mimicStage(tonumber(v2))
        elseif v1 == '2' then
            if v2 == '1' then
                removeStage(0)
                createStage(1)
               cameraFlash('game','000000',1)
                loadScreen()
            elseif v2 == '777' then
                --removeStage(3)
                removeStage(4)
                loadScreen()
                createStage(12)
            elseif v2 == '3.14' then
                callScript('spegCharScript','removeCharacter',{'yoshi'})
                removeStage(99)
                loadScreen()
                createStage(2)
            elseif v2 == '4.66654' then
                removeStage(2)
                loadScreen()
                createStage(3)
            elseif v2 == '13' then
                removeStage(5)
                removeLuaSprite('1Up',true)
                createStage(7)
            elseif v2 == '5.1234' then
                removeStage(3)
                loadScreen()
                createStage(10)
                memCh('picoCrouch')
                memCh('pico')
            elseif v2 == '2' then
                removeStage(1)
                loadScreen()
                createStage(3)
            elseif v2 == '2.5' then
                setProperty('act3smoke.alpha',0.5)
            elseif v2 == '3' then
                removeStage(2)
                loadScreen()
                createStage(3)
            elseif v2 == '4' then
                removeStage(3)
                createStage(4)
            elseif v2 == '5' then
                removeStage(4)
                createStage(5)
               cameraFlash('game','FFFFFF',1)
            elseif v2 == '6' then
                createStage(6)
                loadScreen()
            elseif v2 == '7' then
                createStage(7)
            end
        elseif v1 == '4' then
            if v2 == '0' or v2 == '1' then
                doTweenY('gfPipe','act2gfPipe',getProperty('act2gfPipe.y')-1000,1,'sineOut')
            elseif v2 == '1.5' then
                setProperty('dadGroup.x',-1450)
                --setProperty('dadGroup.y',210)
              setObjectOrder('dadGroup',getObjectOrder('gfGroup'))
                setObjectOrder('dad',getObjectOrder('dadGroup'))
            elseif v2 == '2' then
                doTweenY('dadPipe','act2dadPipe',getProperty('act2dadPipe.y')-1000,1,'sineOut')
            elseif v2 == '3' then
                doTweenY('yoshiPipe','act2yoshiPipe',getProperty('act2yoshiPipe.y')-1000,1,'sineOut')
            end
        elseif v1 == '8' then
            if v2 == '1' then
                setProperty('red.alpha',1)
                setProperty('act4line.alpha',0)
                curState = 9
            elseif v2 == '3' then
                doTweenAlpha('niggaAlpha','nigga',1,1,'linear')
            elseif v2 == '4' then
                setProperty('red.alpha',0)
                setProperty('nigga.alpha',0)
            end
        elseif v1 == '5' then
            doTweenAlpha('act2frontalpha','act2front',0,0.3,'expoIn')
        elseif v1 == '7' then
            if v2 == '1' then
                doTweenAlpha('act4spotlightAlpha','act4spotlight',0.8,10,'sineInOut')
            end
        end
    end
end
function onBeatHit()
    if canBeat then
        rot = -rot
        for i,cams in pairs({'camHUD','camGame'}) do
            setProperty(cams..'.angle',rot)
            doTweenAngle(cams..'AngleThing',cams,0,0.3,'sineOut')
        end
        if mimic == 17 then
            if not lowQuality then
                setProperty('headBG.y',-450)
                setProperty('headBG.alpha',1)
                doTweenY('headBGY','headBG',getProperty('headBG.y')+50,stepCrochet*0.004,'circOut')
                doTweenAlpha('headBGalpha','headBG',0.3,stepCrochet*0.004,'circOut')
            end
        end
    end
    if mimic == 21 then
        dance = 'dance'..(curBeat % 2 == 0 and 'Left' or 'Right') 
        playAnim('lg',dance)
        playAnim('peach',dance)
    end
    if curBeat % 4 == 0 then
        if curState == 3 then
            playAnim('cloud','idle',true)
        end
    end
end
function goodNoteHit(i,d,t,l)
    if t == 'All' or t == 'altAll' or t == 'Pico' or t == 'PicoBF' or t == 'PicoGF' then
        playAnim('pico',getProperty('singAnimations')[d+1],true)
        setProperty('pico.holdTimer', 0)
    end
    if mimic == 2 then
        playAnim('facecambg',d,false)
    end
end
function loadScreen()
callScript('extra_scripts/loadingStage','startLoading')
end
function changeChar(bif,gif,dod)
    triggerEvent((bif ~= nil and 'Change Character' or 'sex'),'bf',bif)
    triggerEvent((gif ~= nil and 'Change Character' or 'sex'),'gf',gif)
    triggerEvent((dod ~= nil and 'Change Character' or 'sex'),'dad',dod)
end
function setPos(tag,xp,yp)
setProperty(tag..'.x',xp)
setProperty(tag..'.y',yp)
end
function memory(path)
    callScript('scripts/optimization','removeFromMemory',{'mario/'..path,true})
end
function unf(t)
    setProperty(t..'.flipX',not getProperty(t..'.flipX'))
end
function unFlip()
    setProperty('boyfriend.flipX',not getProperty('boyfriend.flipX'))
    setProperty('gf.flipX',not getProperty('gf.flipX'))
end
function memCh(tag)
    callScript('scripts/optimization','removeCharacterFromMemory',{tag,true})
end
function onUpdatePost()
    if mimic == 14 then
        setProperty('dad.x',getProperty('dadGroup.x') + (50*math.sin(getSongPosition()/bpm/5)))
    end
end
function lerp(a,b,c) return a+((b-a)*c) end

function onTweenCompleted(tag)
    if tag == 'stageBG1' then
        doTweenAngle('stageBG2','bgNes',0,2)
    elseif tag == 'stageBG2' then
        doTweenAngle('stageBG3','bgNes',-20,3)
    elseif tag == 'stageBG3' then
        doTweenAngle('stageBG4','bgNes',20,6)
    elseif tag == 'stageBG4' then
        doTweenAngle('stageBG5','bgNes',-30,6)
        doTweenX('stageBGX','bg',-1700-200,6)
    elseif tag == 'stageBG5' then
        doTweenAngle('stageBG6','bgNes',0,3)
    elseif tag == 'stageBG6' then
        doTweenAngle('stageBG7','bgNes',-30,4)
        doTweenX('stageBGX','bg',-1700+ 400,4)
    elseif tag == 'stageBG7' then
        doTweenAngle('stageBG8','bgNes',30,3)
    elseif tag == 'stageBG8' then
        doTweenAngle('stageBG9','bgNes',60,3)
    elseif tag == 'stageBG9' then
        doTweenAngle('stageBG10','bgNes',0,3)
    elseif tag == 'stageBG10' then
        doTweenAngle('stageBG11','bgNes',-20,4)
    elseif tag == 'stageBG11' then
        doTweenAngle('stageBG4','bgNes',10,2)
    end
end