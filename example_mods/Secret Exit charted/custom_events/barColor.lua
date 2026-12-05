function onEvent(n,v1,v2)
    if n == 'barColor' then
        setHealthBarColors(v1,getIconColor('boyfriend'))
    end
end
function getIconColor(va)
    getColorFromHex(rgbToHex(getProperty(va..".healthColorArray")))
end
function rgbToHex(array)
    return string.format('%.2x%.2x%.2x', array[1], array[2], array[3])
end