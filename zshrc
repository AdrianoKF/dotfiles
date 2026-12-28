# source $HOMEBREW_PREFIX/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
ZSH_THEME="agnoster"
DEFAULT_USER="adriano"
prompt_context(){}

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in ~/.oh-my-zsh/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  docker
  docker-compose
  helm
  kubectl
  kube-ps1
  golang
  autojump
  virtualenv
  zsh-autosuggestions
)

# Platform and host-specific configuration
_zsh_config="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"
case $OSTYPE in
    darwin*) _zsh_os=darwin ;;
    linux*)  _zsh_os=linux ;;
    *)       _zsh_os= ;;
esac

if [[ -n $_zsh_os && -r "$_zsh_config/os/$_zsh_os.zsh" ]]; then
    source "$_zsh_config/os/$_zsh_os.zsh"
fi

for _cfg in \
    "$_zsh_config/hosts/${HOST%%.*}.zsh" \
    "$HOME/.zshrc.local.pre"
do
    [[ -r "$_cfg" ]] && source "$_cfg"
done

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
    source "$ZSH/oh-my-zsh.sh"
fi

if [[ $ZSH_THEME == agnoster && -r "$_zsh_config/agnoster-prompt-color.zsh" ]] &&
   (( $+functions[prompt_segment] )); then
    source "$_zsh_config/agnoster-prompt-color.zsh"
fi

if [[ -n $_zsh_os && -r "$_zsh_config/os/$_zsh_os.post.zsh" ]]; then
    source "$_zsh_config/os/$_zsh_os.post.zsh"
fi

unset _cfg _zsh_config _zsh_os

export PATH="$PATH:$HOME/.local/bin"

# Rust / Cargo
if [[ -f ${HOME}/.cargo/env ]]; then
  source ${HOME}/.cargo/env
fi

# fzf keybindings / completion
if [[ -r ~/.fzf.zsh ]]; then
  source ~/.fzf.zsh
elif [[ $OSTYPE == linux* ]]; then
  [[ -r /usr/share/fzf/completion.zsh ]] && source /usr/share/fzf/completion.zsh
  [[ -r /usr/share/fzf/key-bindings.zsh ]] && source /usr/share/fzf/key-bindings.zsh
fi

## kube-ps1 integration
KUBE_PS1_SYMBOL_ENABLE=false

# Drop RPROMPT for now, since it interferes with Copilot terminal
# RPROMPT='$(kube_ps1)'

if (( $+commands[gh] && $+functions[compdef] )); then
  source <(gh completion -s zsh)
fi

autoload -Uz bracketed-paste-magic
zle -N bracketed-paste bracketed-paste-magic

function remove_trailing_prompt {
  PASTED=$(sed -e "s/^\$ //g" <<<"$PASTED")
}
zle -N remove_trailing_prompt

zstyle ':bracketed-paste-magic' paste-init remove_trailing_prompt

if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

if [[ -n ${PNPM_HOME:-} && ":${PATH}:" != *":${PNPM_HOME}:"* ]]; then
  export PATH="$PNPM_HOME:$PATH"
fi

if (( $+commands[direnv] )); then
  eval "$(direnv hook zsh)"
fi

# Final local overrides
if [[ -r ~/.zshrc.local ]]; then
  source ~/.zshrc.local
fi

# Let Ctrl+C cancel the SSH prompt after the shell has initialized.
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  if [[ -r "$ZSH_CUSTOM/plugins/ssh-agent/ssh-agent.plugin.zsh" ]]; then
    source "$ZSH_CUSTOM/plugins/ssh-agent/ssh-agent.plugin.zsh"
  elif [[ -r "$ZSH/plugins/ssh-agent/ssh-agent.plugin.zsh" ]]; then
    source "$ZSH/plugins/ssh-agent/ssh-agent.plugin.zsh"
  fi
fi
