if status is-interactive
    # Commands to run in interactive sessions can go here

    atuin init fish | source
    zoxide init fish | source
    starship init fish | source

    alias cd z

    alias ls "eza --icons --color=never"
    alias ll "eza -l --icons --color=never"
    alias la "eza -la --icons --color=never"

    alias yeet "paru -Rns"
    alias .. "cd .."
    alias ff fastfetch
    alias helix hx

    alias nix-list "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system"
    alias nix-gc "sudo nix-collect-garbage -d"
end

# Default editor
set -gx EDITOR helix
set -g fish_greeting

export EDITOR="helix"
