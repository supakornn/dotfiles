function rdp-ubuntu --description 'Connect to the locally configured Ubuntu desktop'
    if set -q argv[1]
        echo 'rdp-ubuntu: this shortcut does not accept arguments.' >&2
        return 2
    end

    set -l settings "$__fish_config_dir/rdp-ubuntu.local"
    if not test -f "$settings"; or not test -r "$settings"
        echo 'rdp-ubuntu: create a private rdp-ubuntu.local file in your Fish config directory.' >&2
        return 2
    end
    if not command -q sdl-freerdp
        echo 'rdp-ubuntu: install the Personal Homebrew bundle first.' >&2
        return 127
    end

    begin
        if not read -l server; or not read -l user; or not read -l service; or not read -l account
            echo 'rdp-ubuntu: expected four lines: server, username, Keychain service, and Keychain account.' >&2
            return 2
        end
        if contains -- '' "$server" "$user" "$service" "$account"; or read -l extra
            echo 'rdp-ubuntu: expected exactly four nonempty lines (no password).' >&2
            return 2
        end

        command security find-generic-password -s "$service" -a "$account" -w 2>/dev/null |
            command sdl-freerdp "/v:$server" "/u:$user" /f +dynamic-resolution /clipboard /cert:deny /from-stdin:force
        set -l result $pipestatus
        if test $result[1] -ne 0
            echo 'rdp-ubuntu: the Keychain lookup or password pipe failed.' >&2
            return 1
        end
        return $result[2]
    end < "$settings"
end
