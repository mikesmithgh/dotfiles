function _pick --description 'pick a directory with ms_pick, then cd to it'
    set --local path (ms_pick $argv[1])
    set --local s $status

    if test $s -eq 0
        cd $path
    else if test $s -ne 130 # 130 = esc
        commandline -f insert-line-under cancel-commandline
        return $s
    end
    commandline -f repaint
end
