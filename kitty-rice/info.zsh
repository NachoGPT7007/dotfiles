# One Kitty pane. No shell startup changes or background jobs.
emulate -L zsh
zmodload zsh/datetime
base=${0:A:h}
view=${1:-info}
trap 'printf "\033[0m\033[?25h"' EXIT
trap 'exit 0' INT TERM HUP
trap 'redraw=1' WINCH
printf '\e[?25l'

need() {
    if ! command -v "$1" >/dev/null; then
        printf 'Missing %s. Press q to close.' "$1"
        read -sk1
        exit 1
    fi
}

draw_info() {
    need fastfetch
    local -a logo=(--logo none)
    local left=$(( (COLUMNS - 92) / 2 + 1 ))
    local top=$(( (LINES - 26) / 2 + 1 ))
    (( top < 1 )) && top=1
    (( left < 1 )) && left=1
    clock_y=0 clock_x=0
    if [[ $view == tile ]] || (( COLUMNS < 92 || LINES < 27 )); then
        # Keep the logo in split panes when the text still fits beside it.
        local width=$(( COLUMNS - 53 ))
        (( width > 28 )) && width=28
        if (( width >= 12 && LINES >= 18 )) && [[ -r $base/portrait.png ]]; then
            logo=(--logo-type kitty-direct --logo "$base/portrait.png" --logo-width $width
                  --logo-height $((width*7/16)) --logo-padding-top 2 --logo-padding-right 2
                  --logo-padding-left $(( (COLUMNS-width-53)/2 )))
        fi
        if (( LINES >= 23 && COLUMNS >= 55 && $+commands[figlet] )); then
            printf '\e[38;2;244;156;180m'
            figlet -f smslant 'Kitty'
            printf '\e[0m'
        fi
    else
        local y=$top line
        (( $+commands[figlet] )) && figlet -f smslant 'Kitty' | while IFS= read -r line; do
            printf '\e[%d;%dH\e[38;2;244;156;180m%s\e[0m' $((y++)) $left "$line"
        done
        printf '\e[%d;%dH\e[38;2;139;190;244m%s\e[0m' $((top+2)) $((left+36)) "$(strftime '%a   /   %Y.%m.%d')"
        clock_y=$((top+2))
        clock_x=$((left+69))
        printf '\e[%d;1H' $((top+5))
        if [[ -r $base/portrait.png ]]; then
            logo=(--logo-type kitty-direct --logo "$base/portrait.png" --logo-width 32 --logo-height 14
                  --logo-padding-left $((left-1)) --logo-padding-top 1 --logo-padding-right 4)
        fi
    fi
    if (( COLUMNS >= 55 && LINES >= 18 )); then
        env -u NO_COLOR fastfetch -c "$base/fastfetch.jsonc" --pipe false "${logo[@]}"
    elif (( LINES >= 9 )); then
        env -u NO_COLOR fastfetch -c none --pipe false --logo none -s os:kernel:uptime:shell:memory:disk
    else
        printf '\e[38;2;244;156;180m  Kitty\e[0m  %s' "$(uname -r)"
    fi
    if [[ $view == tile ]]; then
        printf '\e[%d;1H\e[38;2;127;212;193m[q] close layout\e[0m' $LINES
    elif (( COLUMNS >= 51 && LINES >= 19 )); then
        printf '\e[%d;%dH\e[38;2;127;212;193m[c] clock   [r] rain   [m] audio   [q] close\e[0m' $((LINES-1)) $left
    fi
}

draw_clock() {
    local stamp=$1 line y=$(( (LINES-8)/2+1 )) col=$(( (COLUMNS-64)/2+1 ))
    if (( $+commands[figlet] && COLUMNS >= 66 && LINES >= 12 )); then
        figlet -W -w 90 -f banner "$stamp" | while IFS= read -r line; do
            printf '\e[%d;%dH\e[38;2;127;212;193m%s\e[0m' $((y++)) $col "${line//\#/█}"
        done
        printf '\e[%d;%dH\e[38;2;139;190;244m%s\e[0m' $((y+1)) $((col+19)) "$(strftime '%Y.%m.%d   /   %a')"
    elif (( $+commands[figlet] && COLUMNS >= 52 && LINES >= 6 )); then
        y=$(( (LINES-5)/2+1 ))
        figlet -W -w 90 -f small "$stamp" | while IFS= read -r line; do
            col=$(( (COLUMNS-${#line})/2+1 ))
            printf '\e[%d;%dH\e[2K\e[38;2;127;212;193m%s\e[0m' $((y++)) $col "$line"
        done
    else
        printf '\e[%d;%dH\e[38;2;127;212;193m%s\e[0m' $(((LINES+1)/2)) $((COLUMNS>8 ? (COLUMNS-8)/2+1 : 1)) "$stamp"
    fi
}

redraw=1
while true; do
    if (( redraw || COLUMNS != prev_cols || LINES != prev_lines )); then
        redraw=0
        prev_cols=$COLUMNS prev_lines=$LINES
        printf '\e[0m\e[2J\e[H'
        case $view in
            rain) need cmatrix; printf '\e[?25h'; exec cmatrix -a -s -u 4 -C cyan ;;
            audio)
                need cava
                need pactl
                printf '\e[?25h'
                if ! pactl get-default-sink >/dev/null 2>&1; then
                    print 'No playback device. Press q to close.'
                    read -sk1
                    exit 1
                fi
                # Pulse auto follows the default playback monitor.
                exec cava -p "$base/spectrum.conf" ;;
            clock) ;;
            *) draw_info ;;
        esac
    fi
    now=$(strftime '%H:%M:%S')
    if [[ $view == clock ]]; then
        draw_clock "$now"
    elif (( clock_y )); then
        printf '\e[%d;%dH\e[1;38;2;127;212;193m%s\e[0m' $clock_y $clock_x "$now"
    fi
    if read -sk1 -t 1 key; then
        case $key in
            q|Q|$'\e') exit 0 ;;
            c|C) view=clock; redraw=1 ;;
            r|R) view=rain; redraw=1 ;;
            m|M) view=audio; redraw=1 ;;
        esac
    fi
done
