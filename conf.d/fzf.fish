if type --query fzf
    set -x FZF_CTRL_R_COMMAND ''
    fzf --fish | source
end
