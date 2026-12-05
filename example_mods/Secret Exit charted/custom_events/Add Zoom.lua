use = true
function onEvent(n,v1,v2)
    if n == 'Add Zoom' then
        use = true
        if v1 == '0.0000001' and v2 == '0.0000001' then
            use = false
        end
        flValue1 = tonumber(v1)
        flValue2 = tonumber(v2)
        if v1 == '' then
            flValue1 = 0.015
        end
        if v2 == '' then
            flValue2 = 0.03
        end
        if use == true then
            onZoom(flValue1,flValue2)
        end
    end
end
function onZoom(vl1,vl2)
    runHaxeCode([[
        FlxG.camera.zoom += ]]..vl1..[[;
        camHUD.zoom += ]]..vl2..[[;
        return;
    ]])
end