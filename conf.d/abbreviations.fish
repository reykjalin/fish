# Git.
abbr --add g git
abbr --add gst git status
abbr --add gp git push
abbr --add gpf git push --force-with-lease
abbr --add gpl git pull
abbr --add gplr git pull --rebase
abbr --add gr git rebase
abbr --add grom git rebase origin/main
abbr --add gc git commit
abbr --add gca git commit --amend
abbr --add gcan git commit --amend --no-edit
abbr --add ga git add
abbr --add gap git add --patch
abbr --add gf git fetch
abbr --add gfom git fetch origin main

abbr --command git --add s status
abbr --command git --add p push
abbr --command git --add pf push --force-with-lease
abbr --command git --add pl pull
abbr --command git --add plr pull --rebase
abbr --command git --add r rebase --update-refs
abbr --command git --add rc rebase --continue
abbr --command git --add ra rebase --abort
abbr --command git --add rom rebase origin/main --update-refs
abbr --command git --add c commit
abbr --command git --add ca commit --amend
abbr --command git --add can commit --amend --no-edit
abbr --command git --add a add
abbr --command git --add ap add --patch
abbr --command git --add f fetch
abbr --command git --add fom fetch origin main
abbr --command git --add l log --graph --oneline --decorate-refs-exclude=refs/remotes
abbr --command git --add lom log origin/main.. --graph --oneline --decorate-refs-exclude=refs/remotes
abbr --command git log --add m main.. --graph --oneline --decorate-refs-exclude=refs/remotes

abbr --command git --add m main
abbr --command git --add o origin
abbr --command git --add om origin/main

if type --query difft
    abbr --add -- gd git -c diff.external=difft diff
    abbr --add -- gdm git -c diff.external=difft diff main..
    abbr --add -- gdom git -c diff.external=difft diff origin/main..

    abbr --command git --add -- d -c diff.external=difft diff
    abbr --command git --add -- dm -c diff.external=difft diff main..
    abbr --command git --add -- dom -c diff.external=difft diff origin/main..
else
    abbr --add gd git diff
    abbr --add gdm git diff main..
    abbr --add gdom git diff origin/main..

    abbr --command git --add d diff
    abbr --command git --add dm diff main..
    abbr --command git --add dom diff origin/main..
end

function remote_and_branch
    set branch (git rev-parse --abbrev-ref HEAD)
    echo (git config --get branch.$branch.remote) $branch
end

abbr --command git cb --function remote_and_branch

# Zig build.
abbr --add zb zig build
abbr --add zbw zig build --watch
abbr --add zbr zig build run
abbr --add zbf zig build -Doptimize=ReleaseFast
abbr --add zbfl zig build -Doptimize=ReleaseFast --prefix ~/.local
abbr --add zbs zig build -Doptimize=ReleaseSafe
abbr --add zbsl zig build -Doptimize=ReleaseSafe --prefix ~/.local
abbr --add zt zig test
abbr --add zbt zig build test --summary all

if type --query eza
    abbr --add ls eza --icons
    abbr --add ll eza --icons -lh
    abbr --add la eza --icons -lha
end

if type --query bat
    abbr --add cat bat
end

function edit_changed_files
    echo $EDITOR (git diff --name-only --relative)
end

abbr --add ediff --function edit_changed_files
