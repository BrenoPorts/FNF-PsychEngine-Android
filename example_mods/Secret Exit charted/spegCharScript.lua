chars = {}
charCon = {}
function createChar(tag,json,x,y,player,front)
    if not checkFileExists('characters/'..json..'.json') then
        json = 'bf'
    end
    createInstance(tag,'objects.Character', {x,y,json,player})
    addInstance(tag,front)
    table.insert(chars,tag)
    charCon[tag] = {p = player,defX = x,defY = y,fro = front}
end
function removeCharacter(tag)
charCon[tag] = nil
removeLuaSprite(tag..'Icon',true)
simpleRemove(tag)
table.remove(chars,tag)
end
function simpleRemove(tag)
callMethod(tag..'.kill', {''})
callMethod(tag..'.destroy', {''})
callMethod('remove', {instanceArg(tag)})
callMethod('variables.remove',{tag})
end
function onUpdatePost()
    for i, ch in pairs(chars) do
        if stringStartsWith(getProperty(ch..'.animation.curAnim.name'),'sing') then
            if getProperty(ch..'.holdTimer') >= 0.4 then
                callMethod(ch..'.dance',{''})
            end
        end
    end
end
function onCountdownTick(c)
    for _, ch in pairs(chars) do
        if getProperty(ch..'.danceIdle') or (c == 2 or c == 4) then
            callMethod(ch..'.dance', {''})
        end
    end
end
function onBeatHit()
    for _, ch in pairs(chars) do
        if stringStartsWith(getProperty(ch..'.animation.curAnim.name'),'idle') or stringStartsWith(getProperty(ch..'.animation.curAnim.name'),'dance') then
            if curBeat % getProperty(ch..'.danceEveryNumBeats') == 0 then
                callMethod(ch..'.dance',{''})
            end
        end
    end
end
function onEvent(n,v1,v2)
    for _, ch in pairs(chars) do
        if v1 == ch then
            if n == 'Extra Play Anim' then
                callMethod(ch..'.playAnim', {v2,true})
                setProperty(ch..'.specialAnim',true)
            elseif n == 'Extra Alt Anim' then
                setProperty(ch..'.idleSuffix',v2)
            elseif n == 'Change Extra Character' then
                simpleRemove(ch)
                createInstance(ch,'objects.Character', {charCon[ch].defX,charCon[ch].defY,v2,charCon[ch].p})
                addInstance(ch,charCon[ch].fro)
            elseif n == 'Remove Extra Character' then
                removeCharacter(ch)
            end
        end
    end
end