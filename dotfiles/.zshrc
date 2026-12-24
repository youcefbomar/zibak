# Created by newuser for 5.9.2
autoload -Uz compinit promptinit
# Autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
# Syntax highlighting (must be LAST)
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

compinit
# This will set the default prompt to starship
eval "$(starship init zsh)"
# Zoxide
eval "$(zoxide init zsh)"

zstyle ':completion:*' menu select


[ -s "/home/joseph/.jabba/jabba.sh" ] && source "/home/joseph/.jabba/jabba.sh"

# Hermes Agent command
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
