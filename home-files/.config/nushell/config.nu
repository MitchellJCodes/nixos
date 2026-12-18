# Silence banner
$env.config.show_banner = false

# Aliases
alias cat = bat --plain --paging=never
alias ff = fastfetch
alias neofetch = fastfetch
alias helix = hx
alias lg = lazygit
alias nix-list = sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
alias nix-gc = sudo nix-collect-garbage -d

# Direnv integration
use std/config *

$env.config.hooks.env_change.PWD = (
    $env.config.hooks.env_change.PWD? | default []
)

$env.config.hooks.env_change.PWD ++= [{||
    if (which direnv | is-empty) {
        return
    }

    direnv export json
    | from json
    | default {}
    | load-env

    $env.PATH = do (env-conversions).path.from_string $env.PATH
}]

# Alt+S toggle sudo
$env.config.keybindings ++= [
    {
        name: toggle_sudo
        modifier: alt
        keycode: char_s
        mode: [emacs vi_insert vi_normal]
        event: {
            send: executehostcommand
            cmd: "let cmd = (commandline); commandline edit (if $cmd starts-with 'sudo ' { $cmd | str replace -r '^sudo ' '' } else { 'sudo ' ++ $cmd });"
        }
    }
]

# Fish completer
let fish_completer = {|place|
    ^fish --command $"complete '--do-complete=($place.command | str replace --all "'" "\\'" | str join ' ')'"
    | from tsv --flexible --noheaders --no-infer
    | rename value description
    | update value {|row|
        let value = $row.value
        let need_quote = ['\' ',' '[' ']' '(' ')' ' ' '\t' "'" '"' "`"] | any {$in in $value}

        if ($need_quote and ($value | path exists)) {
            let expanded_path = if ($value starts-with '~') {
                $value | path expand --no-symlink
            } else {
                $value
            }

            $'"($expanded_path | str replace --all "\"" "\\\"")"'
        } else {
            $value
        }
    }
}

# Carapace completer
let carapace_completer = {|place|
    ^carapace $place.command.0 nushell ...$place.command
    | from json
}

# Combined completer
let external_completer = {|place|
    match $place.command.0 {
        # Fish has particularly good Git completions
        git => $fish_completer

        # Fish handles Nushell's external commands well too
        nu => $fish_completer

        # Carapace handles everything else
        _ => $carapace_completer
    } | do $in $place
}
$env.config.completions.external.completer = $external_completer

# ls icons
def ls [
    --all (-a)
    --long (-l)
] {
    let files = if $all {
        if $long { command ls -la } else { command ls -a }
    } else {
        if $long { command ls -l } else { command ls }
    }

    $files | table --icons
}
