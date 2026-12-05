function getoHud()
    local hud = {}
    if hideHud then
        if timeBarType ~= 'Disabled' then
            if version >= '0.7' then
                hud = {'timeBar','timeTxt'}
            else
                hud = {'timeBar','timeBarBG','timeTxt'}
            end
        end
    else
        if timeBarType ~= 'Disabled' then
            if version >= '0.7' then
                hud = {'timeBar','timeTxt','scoreTxt','iconP1','dadIcon','healthBar'}
            else
                hud = {'timeBar','timeBarBG','timeTxt','scoreTxt','iconP1','dadIcon','healthBar','healthBarBG'}
            end
        else
            if version >= '0.7' then
                hud = {'scoreTxt','iconP1','dadIcon','healthBar'}
            else
                hud = {'scoreTxt','iconP1','dadIcon','healthBar','healthBarBG'}
            end
        end
    end
    return hud
end

function hudoAlpha(alpha,speed,easing)
    for i, hud in pairs(getoHud()) do
        cancelTween(hud..'Alpha')
        if speed ~= 0 then
            doTweenAlpha(hud..'Alpha',hud,alpha,speed,easing)
        else
            setProperty(hud..'.alpha',alpha)
        end
    end
end

function hudVisible(visible)
    for i, hud in pairs(getHud()) do
        setProperty(hud..'.visible',visible)
    end
end