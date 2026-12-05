curLevel = 0
function onCreate()
    if checkFileExists(currentModDirectory..'/data/already secret.txt') then
        setPropertyFromClass("openfl.Lib", "application.window.title","Friday Night Funkin' Pysch Engine | Secret Exit | Raul")
    else
    	setPropertyFromClass("openfl.Lib", "application.window.title","???")
    end
end
function onEvent(n,v1,v2)
    if n == 'Show Song' then
        if v1 == '0' then
            if not checkFileExists(currentModDirectory..'/data/already secret.txt') then
                saveFile(currentModDirectory..'/data/already secret.txt','The chart is not overcharted, you have skill issue')
            end
            curLevel = curLevel+1
        	setPropertyFromClass("openfl.Lib", "application.window.title","Friday Night Funkin' Pysch Engine | Secret Exit (Act ".. curLevel..") | Raul")
        end
    end
end
function onDestroy()
    setPropertyFromClass("openfl.Lib", "application.window.title","Friday Night Funkin' Pysch Engine")
end