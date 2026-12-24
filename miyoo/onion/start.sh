#!/bin/sh
# Mario Kart 64 (SpaghettiKart) on the Miyoo Mini Plus
cd "$(dirname "$0")" || exit 1
PATH="$PATH:/mnt/SDCARD/.tmp_update/bin"
unset LD_PRELOAD
export LD_LIBRARY_PATH="/config/lib:/customer/lib:$LD_LIBRARY_PATH"

# Language of the messages: the one of Onion
language=$(sed -n 's/.*"language"[^"]*"\([a-z]*\)\.lang.*/\1/p' /appconfigs/system.json 2>/dev/null)

# say EN DE FR: the text in the right language
say() {
    case "$language" in
        de) echo "$2" ;;
        fr) echo "$3" ;;
        *) echo "$1" ;;
    esac
}

# close_panel SECONDS: waits for the panel to close by itself, then ends it, so that it can never block the game
close_panel() {
    n=0
    while [ $n -lt "$1" ] && kill -0 $panel 2>/dev/null; do
        sleep 1
        n=$((n + 1))
    done
    if kill $panel 2>/dev/null; then
        sleep 1
        kill -9 $panel 2>/dev/null
    fi
    rm -f /tmp/dismiss_info_panel
}

message() {
    echo "$1" >> convert.log
    infoPanel --title "Mario Kart 64" --message "$1" --auto &
    panel=$!
    close_panel 8
}

# First start: create mk64.o2r from the ROM. The ROM is only read.
convert_rom() {
    : > convert.log
    set --
    for rom in *; do
        case "$rom" in
            *.[zZnNvV]64) [ -f "$rom" ] && set -- "$@" "$rom" ;;
        esac
    done
    if [ $# = 0 ]; then
        message "$(say 'No ROM found.\nCopy your own ROM (.z64, .n64, .v64) to\nRoms/PORTS/Games/MarioKart64' \
            'Keine ROM gefunden.\nKopiere deine eigene ROM (.z64, .n64, .v64) nach\nRoms/PORTS/Games/MarioKart64' \
            'Aucune ROM.\nCopiez votre ROM (.z64, .n64, .v64) dans\nRoms/PORTS/Games/MarioKart64')"
        return 1
    fi

    rm -f /tmp/dismiss_info_panel
    infoPanel --title "Mario Kart 64" --persistent --no-footer --message "$(say \
        'Preparing the game data ...\nThis happens only once and takes about\n4 minutes. Please do not switch off.' \
        'Spieldaten werden vorbereitet ...\nDas passiert nur einmal und dauert etwa\n4 Minuten. Bitte nicht ausschalten.' \
        'Préparation des données ...\nUne seule fois, environ 4 minutes.\nVeuillez ne pas éteindre.')" &
    panel=$!
    result=1
    for rom in "$@"; do
        echo "== $rom" >> convert.log
        # The archive gets its name only when it is complete
        if ./mkassets convert -o mk64.tmp "$rom" >> convert.log 2>&1 && [ -s mk64.tmp ]; then
            sync
            mv -f mk64.tmp mk64.o2r && sync && result=0
            break
        fi
        rm -f mk64.tmp
    done
    touch /tmp/dismiss_info_panel
    close_panel 3

    [ $result = 0 ] || message "$(say 'This ROM could not be used.\nOnly the American version works.\nDetails: convert.log' \
        'Diese ROM ist nicht verwendbar.\nNur die amerikanische Version geht.\nDetails: convert.log' \
        'ROM non utilisable.\nSeule la version américaine convient.\nDétails : convert.log')"
    return $result
}

[ -s mk64.o2r ] || convert_rom || exit 1

export SHIP_HOME="$PWD" SDL_VIDEODRIVER=dummy SDL_AUDIODRIVER=dummy
export SOFT_STATS=900
[ -f log.txt ] && mv -f log.txt log-previous.txt
./Spaghettify > log.txt 2>&1
echo "exit code $?" >> log.txt
sync
