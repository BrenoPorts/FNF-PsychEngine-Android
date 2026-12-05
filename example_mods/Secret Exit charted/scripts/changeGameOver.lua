local gO = ''
local su = 'substates.GameOverSubstate'
function onCreate()
    if version <= '0.6.3' then
        su = 'GameOverSubstate'
    end
end
function onUpdate()
bfGameOver = 'bfASdeath'
setPropertyFromClass(su,'characterName',gO)
end
function onGameOver()
setPropertyFromClass(su,'characterName',gO)
end