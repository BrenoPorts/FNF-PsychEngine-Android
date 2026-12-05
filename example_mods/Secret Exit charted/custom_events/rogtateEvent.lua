rotCam = false
rotCamSpd = 0
rotCamRange = 0

rotCamInd = 0

function onEvent(name, v1, v2)
    if name == "rotateEvent" then
        if v1 == '0' and v2 == '0' or v1 == '' and v2 == '' then
            rotCam = false
            doTweenAngle('caAg','camHUD',0,1,'backOut')
            doTweenAngle('caAg2','camGame',0,1,'backOut')
        else
            rotCam = true
            rotCamSpd = tonumber(v1)
            rotCamRange = tonumber(v2)
        end
    end
end

function onUpdate(elapsed)
    if rotCam then
        rotCamInd = rotCamInd + (elapsed / (1 / 120))
        setProperty("camHUD.angle", math.sin(rotCamInd / 100 * rotCamSpd) * rotCamRange)
        setProperty("camGame.angle", math.sin(rotCamInd / 100 * rotCamSpd) * rotCamRange)
    end
end