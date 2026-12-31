alias -- -='cd -'

alias ...='cd ../../'
alias ....='cd ../../../'
alias .....='cd ../../../../'
alias ......='cd ../../../../../'

if command ls --time-style=long-iso --hyperlink=auto --group-directories-first -d / >/dev/null 2>&1; then
	alias ls='ls -hF --color=auto --time-style=long-iso --hyperlink=auto'
	alias l='ls --group-directories-first'
elif command ls -D '%F %R' -d / >/dev/null 2>&1; then
	alias ls='ls -hF --color=auto -D "%F %R"'
	alias l='ls'
else
	alias ls='ls -hF --color=auto'
	alias l='ls'
fi

alias la='l -A'
alias ll='l -o'  # -o  `-l` without group
alias lla='ll -A'

alias lt='ls -ot'
alias lta='lt -A'

alias lS='ls -oS'  # -S  sort by size
alias lSa='lS -A'

# `-o` (`--open-tty`) is useful for interactive apps
alias xargs='xargs -t -o -P 0'
alias grep='grep --color'
alias mkdir='mkdir -pv'

alias mv='mv -iv'
# Use CoW if possible
if command cp --reflink=auto --version >/dev/null 2>&1; then
	alias cp='cp --reflink=auto -Riv'
elif [ "$(uname -s)" = 'Darwin' ]; then
	alias cp='cp -c -Riv'
else
	alias cp='cp -Riv'
fi
alias rm='rm -rIv'  # `-I` == `--interactive=once`

alias wget='wget --hsts-file="${XDG_DATA_HOME:-$HOME/.local/share}/wget/.wget-hsts"'

alias suod='sudo'
alias sduo='sudo'
alias sodu='sudo'
alias soud='sudo'

alias g='git'
alias gti='git'

alias c='code'
alias n='nvim'

alias initlua='(cd "${XDG_CONFIG_HOME:-$HOME/.config}/nvim" && n init.lua)'
alias pluginslua='(cd "${XDG_CONFIG_HOME:-$HOME/.config}/nvim" && n lua/plugins.lua)'

alias profile='(cd "$HOME" && $EDITOR .profile)'

alias sshconf='(cd "$HOME/.ssh" && $EDITOR config)'
alias gitconf='(cd "${XDG_CONFIG_HOME:-$HOME/.config}/git" && $EDITOR config)'

# Parameter substitution is not used for compatibility reasons
alias path='echo "$PATH" | tr ":" "\n"'
