THIS_FILE="${BASH_SOURCE:-$0}"

for script in "${THIS_FILE%/*}"/*/*.sh; do
	. "$script"
done

unset THIS_FILE script
