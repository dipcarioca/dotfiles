cat .cache/wal/sequences

alias ytmp3='yt-dlp --extract-audio --audio-format mp3'
alias py='python'

if type -q dnf
    alias rmdnf="sudo dnf remove"
    alias cleardnf="sudo dnf clean all"
    alias fixdnf="sudo systemctl stop packagekit; sudo rm -f /var/lib/rpm/.rpm.lock"
    alias upfedora='sudo dnf upgrade -y; and flatpak update -y'
else if type -q pacman
    alias rmpacman="sudo pacman -Rsn"
    alias clearpacman="sudo pacman -Scc"
    alias fixpacman="sudo rm /var/lib/pacman/db.lck"
    alias uparch='paru -Syu --noconfirm; and flatpak update -y'
end

# --- environments variants ---
set -gx LANG "pt_BR.UTF-8"
set -gx LC_ALL "pt_BR.UTF-8"
set -gx EDITOR nvim
set -gx TERMINAL kitty
fish_add_path $HOME/.local/bin

# --- color for autosugesstion ---
set -g fish_color_autosuggestion d01313

function fish_prompt
    set_color red
    echo -n (prompt_pwd) " > "
    set_color normal
end

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
