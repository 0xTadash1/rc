THIS_DIRECTORY="${${(%):-%x}:A:h}"

. "$THIS_DIRECTORY/rc.plugin.sh"

for script in "$THIS_DIRECTORY"/*/*.zsh; do
	. "$script"
done

unset THIS_DIRECTORY script
