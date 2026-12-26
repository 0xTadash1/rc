# Set GPG_TTY for gpg-agent to know the current terminal
export GPG_TTY="$TTY"
gpg-connect-agent UPDATESTARTUPTTY /bye >/dev/null 2>&1

if [[ -z "$SSH_AGENT_PID" ]]; then
	gpg_agent_ssh_support="$(gpgconf --list-options 'gpg-agent' 2>/dev/null \
		| awk -F':' '$1=="enable-ssh-support" {print $10}')"

	if [[ "$gpg_agent_ssh_support" == 1 ]]; then
		if [[ "${gnupg_SSH_AUTH_SOCK_by:-0}" != "$$" ]]; then
			export SSH_AUTH_SOCK="$(gpgconf --list-dirs 'agent-ssh-socket')"
		fi
	elif [[ -z "$SSH_AUTH_SOCK" ]]; then
		echo 'Warning: neither ssh-agent nor gpg-agent is available for SSH. To use gpg-agent:'
		echo '	mkdir -p -m 700 "${GNUPGHOME:-$HOME/.gnupg}"'
		echo '	echo enable-ssh-support >> "${GNUPGHOME:-$HOME/.gnupg}/gpg-agent.conf"'
		echo '	gpgconf --kill gpg-agent'
		echo 'Then open a new shell.'
	fi

	unset gpg_agent_ssh_support
fi
