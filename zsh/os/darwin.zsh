# Homebrew may already be initialized by the login profile.
typeset -U fpath
if [[ -z ${HOMEBREW_PREFIX:-} || ":$PATH:" != *":$HOMEBREW_PREFIX/bin:"* ]]; then
    for _brew in \
        "${commands[brew]}" \
        "${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/bin/brew}" \
        /opt/homebrew/bin/brew \
        /usr/local/bin/brew
    do
        [[ -x $_brew ]] || continue
        eval "$("$_brew" shellenv)"
        break
    done
    unset _brew
fi

plugins+=(macos brew)

if [[ -n ${HOMEBREW_PREFIX:-} ]]; then
    if [[ -r "$HOMEBREW_PREFIX/share/google-cloud-sdk/path.zsh.inc" ]]; then
        source "$HOMEBREW_PREFIX/share/google-cloud-sdk/path.zsh.inc"
    fi
    if [[ -d "$HOMEBREW_PREFIX/opt/libpq/bin" ]]; then
        export PATH="$HOMEBREW_PREFIX/opt/libpq/bin:$PATH"
    fi
fi

export PNPM_HOME="${PNPM_HOME:-$HOME/Library/pnpm}"
