if [[ -n ${HOMEBREW_PREFIX:-} && -r "$HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc" ]]; then
    source "$HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc"
fi

if [[ -r ~/.iterm2_shell_integration.zsh ]]; then
    source ~/.iterm2_shell_integration.zsh
fi
