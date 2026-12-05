
local extraCharacters = {}

function onCreate()
    addLuaScript('extra_scripts/extraIcon')
    runHaxeCode(
        [[
            setVar('extraCharacterGroup',{
                x: null,
                y: null,
                members: []
            });
            return;
        ]]
    )
end

function createCharacter(char,json,x,y,isPlayer,addIcon)
    if checkFileExists('characters/'..json..'.json') then
        if isPlayer == nil then
            isPlayer = false
        end
        table.insert(extraCharacters,char)
        runHaxeCode(
            [[
                var isPlayer = ]]..tostring(isPlayer)..[[;
                var character = new Character(]]..x..','..y..',"'..json..[[",isPlayer);
                game.modchartSprites.set("]]..char..[[",character);
                
                if(isPlayer){
                    game.insert(game.members.indexOf(game.boyfriendGroup),character);
                }
                else{
                    game.insert(game.members.indexOf(game.dadGroup),character);
                }
                return;
            ]]
        )
        if addIcon then
            callScript('extra_scripts/extraIcon','addExtraIcon',{char..'Icon',getProperty(char..'.healthIcon'),false,isPlayer == true,true})
        end
    end
end

function removeCharacter(char,removeImageFromMemory)
    if luaSpriteExists(char) then
        if removeImageFromMemory then
            local imageFile = runHaxeCode(
                [[

                    var image = game.modchartSprites.get("]]..char..[[").imageFile;
                    game.modchartSprites.get("]]..char..[[").kill();
                    game.modchartSprites.get("]]..char..[[").destroy();
                    game.modchartSprites.remove("]]..char..[[");
                    return image;
                ]]
            )
            callScript('scripts/optimization','removeFromMemory',{imageFile})
        else
            runHaxeCode(
                [[
                    game.modchartSprites.get("]]..char..[[").kill();
                    game.modchartSprites.get("]]..char..[[").destroy();
                    game.modchartSprites.remove("]]..char..[[");
                    return; 
                ]]
            )
        end
        for i, chars in pairs(extraCharacters) do
            if char == chars then
                table.remove(extraCharacters,i)
                break
            end
        end
    end
end

function addExtraCharToList(character)
    if checkFileExists('characters/'..character..'.json') then
        runHaxeCode(
            [[
                var charArray = getVar('extraCharacterGroup');
                if(charArray != null && charArray.members[']]..character..[['] == null){
                    var newChar = new Character(charArray.x,charArray.y,']]..character..[[',false);
                    newChar.alpha = 0.001;
                    charArray.members["]]..character..[["] = newChar;
                    
                    game.insert(game.members.indexOf(game.dadGroup),newChar);
                }
                return;
            ]]
        )
    end
end
function changeExtraCharacter(character, lua) -- character = character json, lua = the name of the sprite already created
    addExtraCharToList(character)
    runHaxeCode(
        [[
            var charArray = getVar('extraCharacterGroup');
            
            if(charArray.members[']]..character..[['] != null){
                var char = game.modchartSprites.get(']]..lua..[[');
                if(char == null){
                    char = getVar(']]..lua..[[');
                }
                if(char == null){
                    return false;
                }
                
                var newChar = charArray.members["]]..character..[["];
                newChar.alpha = 1;
                if(charArray.x == null){
                    newChar.x = char.x - char.positionArray[0];
                }
                else{
                    newChar.x = charArray.x;
                }
                if(charArray.y == null){
                    newChar.y = char.y - char.positionArray[1];
                }
                else{
                    newChar.y = charArray.y;
                }
                newChar.x += newChar.positionArray[0];
                newChar.y += newChar.positionArray[1];
                char.alpha = 0;
                char = newChar;
                if(game.modchartSprites.exists(']]..lua..[[')){
                    game.modchartSprites.set(']]..lua..[[',char);
                }
                if(getVar(']]..lua..[[') != null){
                    setVar(']]..lua..[[',char);
                }
                return true;
            }
            return false;
        ]]
    )
end
function resetExtraCharPos(char,whichGroup)
    if luaSpriteExists(char) then
        if whichGroup == nil then
            if getProperty(char..'.isPlayer') then
                whichGroup = 'boyfriendGroup'
            else
                whichGroup = 'dadGroup'
            end
        elseif whichGroup == 'dad' then
            whichGroup = 'dadGroup'
        elseif whichGroup == 'gf' then
            whichGroup = 'gfGroup'
        else
            whichGroup = 'boyfriendGroup'
        end
        setProperty(char..'.x',getProperty(whichGroup..'.x') + getProperty(char..'.positionArray[0]')*(getProperty(char..'isPlayer') and -1 or 1))
        setProperty(char..'.y',getProperty(whichGroup..'.y') + getProperty(char..'.positionArray[1]'))
    end
end
function onBeatHit()
    local characters = ''
    for i, char in pairs(extraCharacters) do
        characters = ',"'..char..'"'
    end
    characters = string.sub(characters,2)
    runHaxeCode(
        [[
            for(char in []]..characters..[[]){
                var extraChar = game.getLuaObject(char);
                if(extraChar != null && !extraChar.specialAnim && extraChar.holdTimer == 0 && !StringTools.startsWith(extraChar.animation.curAnim.name,'sing')){
                    extraChar.dance();
                }
            }
            return;
        ]]
    )
end
function onEvent(n,v1,v2)
    if n == 'Triggers All Stars' then
        if v1 == '2' and v2 == '2' then
            callScript('extra_scripts/extraCharacter','removeCharacter',{'yoshi',true})
        end
    end
end