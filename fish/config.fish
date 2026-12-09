# Commands to run in interactive sessions can go here
if status is-interactive
    # No greeting
    set fish_greeting

    fish_add_path $HOME/.cargo/bin
    fish_add_path $HOME/.local/share/gem/ruby/3.4.0/bin
    fish_add_path /opt/rocm/bin

    # Use starship
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != linux
        starship init fish | source
        enable_transience
    end

    # Keep terminal colors under the terminal emulator's own config.

    # Aliases
    # kitty doesn't clear properly so we need to do this weird printing
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    alias pamcan pacman
    alias q 'qs -c ii'
    if test "$TERM" != linux
        alias ls 'eza --icons=auto'
        alias ll 'eza -lh --icons=auto --git'
        alias la 'eza -lah --icons=auto --git'
        alias lt 'eza --tree --level=2 --icons=auto'
        alias tree 'eza --tree --icons=auto'
    end

    function y
        set --local tmp (mktemp -t yazi-cwd.XXXXXX)
        command yazi --cwd-file="$tmp" $argv

        if read --local cwd <"$tmp"; and test -n "$cwd"; and test "$cwd" != "$PWD"
            builtin cd -- "$cwd"
        end

        command rm -f -- "$tmp"
    end

    function launch
        command $argv >/dev/null 2>&1 &
        disown
    end

end

set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME
set -gx PATH $HOME/.cabal/bin /home/wsad1/.ghcup/bin $PATH # ghcup-env
