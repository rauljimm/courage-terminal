# Applies the palette in any terminal, at the first prompt so it wins over config.fish.
if status is-interactive; and test "$TERM" != linux
    function __courage_colors --on-event fish_prompt
        functions --erase __courage_colors
        set -l conf (path dirname $__fish_config_dir)/kitty/courage/courage.conf
        test -r $conf; or return
        while read -l key value
            switch $key
                case 'color*'
                    printf '\e]4;%s;%s\e\\' (string replace color '' $key) $value
                case foreground
                    printf '\e]10;%s\e\\' $value
                case background
                    printf '\e]11;%s\e\\' $value
                case cursor
                    printf '\e]12;%s\e\\' $value
            end
        end <$conf
    end
end
