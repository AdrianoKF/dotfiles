mdman() {
    setopt localoptions pipefail

    if (( $# == 0 )); then
        if [[ -t 0 ]]; then
            echo "Usage: mdman [file1.md file2.md ...] or pipe content to mdman" >&2
            return 1
        fi
        pandoc -s -t man | mandoc -a
        return $?
    fi

    local file result=0
    for file in "$@"; do
        if [[ ! -f "$file" ]]; then
            printf 'File not found: %s\n' "$file" >&2
            result=1
            continue
        fi
        printf '=== %s ===\n' "$file"
        pandoc "$file" -s -t man -V "title=$file" | mandoc -a || result=1
        printf '\n'
    done
    return "$result"
}

function fkill() {
  local query=$1
  if [ -n "$query" ]; then
    query="-q $query"
  fi

  ps -eo ppid,pid,command | fzf --bind='enter:become(kill {+2})' --layout reverse --height 40% $query
}
