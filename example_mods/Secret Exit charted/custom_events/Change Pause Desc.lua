function onEvent(n,v1,v2)
    if n == "Change Pause Desc" then
        saveFile(currentModDirectory.."/data/"..songPath.."/desc.txt", getTextFromFile(currentModDirectory.."/data/"..songPath.."/desc"..v1..".txt"))
    end
end

function onCreate()
    saveFile(currentModDirectory.."/data/"..songPath.."/desc.txt", getTextFromFile(currentModDirectory.."/data/"..songPath.."/desc1.txt"))
end