function __fish_prompt_is_light
    # Allow terminals with their own theme to override automatic detection:
    # set -g fish_prompt_theme light  # or dark
    if set -q fish_prompt_theme
        switch (string lower -- $fish_prompt_theme[1])
            case light
                return 0
            case dark
                return 1
        end
    end

    # Some terminals advertise their foreground/background palette indexes.
    if set -q COLORFGBG
        switch (string split ';' -- $COLORFGBG)[-1]
            case 7 15
                return 0
            case 0 8
                return 1
        end
    end

    # Ghostty follows macOS appearance via its light:/dark: theme setting.
    if command -sq defaults
        not string match -qi dark -- (command defaults read -g AppleInterfaceStyle 2>/dev/null)
        and return 0
    end

    return 1
end

function __fish_prompt_hashed_color --argument-names seed light_theme
    set -l checksum (printf '%s\n' "$seed" | cksum | string split -f1 ' ')

    if test "$light_theme" = 1
        # Dark accents chosen to stay readable against Catppuccin Latte's
        # #eff1f5 background. The checksum still gives each path a stable color.
        set -l palette \
            9d3d5c a83846 a62985 7132a8 b01836 a33d47 b84a00 \
            8a6100 3d7625 14756f 086f8c 2462a8 4f55b3 76428a
        set -l palette_index (math "$checksum % "(count $palette)' + 1')
        set_color $palette[$palette_index]
        return
    end

    # Preserve the original brightening algorithm for dark backgrounds.
    set -l shas (math --base=hex $checksum | string sub -s 3 | string pad -c 0 -w 6 | string match -ra ..)
    set -l col 0x$shas[1..3]

    while test (math 0.2126 x $col[1] + 0.7152 x $col[2] + 0.0722 x $col[3]) -lt 120
        set col[1] (math --base=hex "min(255, $col[1] + 60)")
        set col[2] (math --base=hex "min(255, $col[2] + 60)")
        set col[3] (math --base=hex "min(255, $col[3] + 60)")
    end

    set -l color (string replace 0x '' $col | string pad -c 0 -w 2 | string join '')
    set_color $color
end

function fish_prompt
    set -l last_status $status

    set -l normal (set_color normal)
    set -l usercolor (set_color $fish_color_user)

    # set -l delim \U25BA
    # If we don't have unicode use a simpler delimiter
    # string match -qi "*.utf-8" -- $LANG $LC_CTYPE $LC_ALL; or set delim ">"

    set -l delim "> "

    fish_is_root_user; and set delim "# "

    set -l light_theme 0
    __fish_prompt_is_light; and set light_theme 1

    set -l cwd (set_color $fish_color_cwd)
    if command -sq cksum
        # Hashing makes a directory's color random-looking but deterministic.
        set cwd (__fish_prompt_hashed_color (pwd -P) $light_theme)
    end

    # Prompt status only if it's not 0
    set -l prompt_status
    test $last_status -ne 0; and set prompt_status (set_color $fish_color_status)" [$last_status]$normal"

    # Only show host if in SSH or container
    # Store this in a global variable because it's slow and unchanging
    if not set -q prompt_host
        set -g prompt_host ""
        if set -q SSH_TTY
            or begin
                command -sq systemd-detect-virt
                and systemd-detect-virt -q
            end
            set prompt_host $usercolor$USER$normal@(set_color $fish_color_host)$hostname$normal":"
        end
    end

    set -l wt (string match --regex --groups-only '/world/trees/([a-zA-Z0-9-_]+)/' (pwd -P))
    test -n "$wt"; and set -l wt " [$wt]"

    set -l colorwt (set_color normal)
    if command -sq cksum
        set colorwt (__fish_prompt_hashed_color "$wt" $light_theme)
    end

    # Shorten pwd if prompt is too long
    set -l pwd (prompt_pwd)

    echo -n -s $prompt_host $cwd $pwd $colorwt $wt $normal $prompt_status $delim
end
