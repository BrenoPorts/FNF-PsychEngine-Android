function onEvent(n)
    if n == 'Gay Char' then
    runTimer('colorTimer1',0.2)
    enable = not enable
    end
end
enable = false
list = {{'0xFFFF3232','0xFFFF0000','0xFFFF6400','0xFFFFFF00','0xFF96DD56','0xFF00DD56','0xFF3CDDB4','0xFF7832BA','0xFFC832FF','0xFFFF64FF','0xFFFF6464'},{'1','2','3','4','5','6','7','8','9','A','B','C'}}
curColor = 1
function onTimerCompleted(t)
    if stringStartsWith(t,'colorTimer') then
        if enable then
            cT()
        else
            doTweenColor('boyfriendColorback', 'boyfriend','0',0.00001,'quadInOut')
            doTweenColor('iconP1Colorback', 'iconP1','0',0.00001,'quadInOut')
        end
    end
end
function cT()
curColor = curColor == 11 and 1 or curColor+1
doTweenColor('boyfriendColor','boyfriend',list[1][curColor],0.2,'quadInOut')
doTweenColor('iconP1Color','iconP1',list[1][curColor],0.2,'quadInOut')
runTimer('colorTimer'..list[2][curColor],0.2)
end