playState = 'states.PlayState'
function onCreatePost()
    if getPropertyFromClass(playState, 'chartingMode') == false then
        addLuaScript('scripts/pause/pause')
    end
end