if status is-interactive
    set theme_type (defaults read -g AppleInterfaceStyle 2>/dev/null || echo "Light")

    # Choose the right theme depending on system theme.
    if test $theme_type = Light
        fish_config theme choose "Catppuccin Latte"
    else
        fish_config theme choose "Catppuccin Mocha"
    end
end
