bop = 8
function onEvent(n,v1,v2)
    if n == 'bopCam' then
        if v1 == 'left' or v1 == 'right' then
            bop = 8*(v1 == 'left' and -1 or 1)
        else
            bop = -bop
        end
        for i,cam in pairs({'camHUD','camGame'}) do
            setProperty(cam..'.angle',bop)
            doTweenAngle(cam..'BopAngle',cam,0,stepCrochet*4/1000,'linear')
    end
end