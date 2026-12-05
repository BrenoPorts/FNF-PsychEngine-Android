dir = {'singLEFT','singDOWN','singUP','singRIGHT'}
function onEvent(n,v1,v2)
    if n == 'noteHitEvent' then
        split = stringSplit(v2, ",")
        chara = split[1]
        if chara == 'bf' then
            chara = 'boyfriend'
        end
        note = split[2]
        if note:find('left') then
            note = 1
        elseif note:find('down') then
            note = 2
        elseif note:find('up') then
            note = 3
        elseif note:find('right') then
            note = 4
        else
            note = tonumber(split[2])
        end
        playAnim(chara,dir[note]..v1,true)
        setProperty(chara..'.holdTimer',0)
    end
end