#!/bin/sh
# List or remove Emacs backup, autosave, lock and undo-tree files, including in subdirectories.

usage="Usage: emacs_cleanup [-f] [-h] [directory ...]
  (no flag)  list the files that -f would delete
  -f         delete them
  -h         show this help"

action=
case "$1" in
    -f) action=-delete; shift ;;
    -h) echo "$usage"; exit 0 ;;
    -*) echo "$usage" >&2; exit 1 ;;
esac
[ $# -eq 0 ] && set -- .

if [ -z "$action" ]; then
    printf '%s\n\nFiles that would be deleted with -f:\n' "$usage"
else
    echo "Deleting:"
fi

# *~ also matches *.~undo-tree~. Lock files (.#*) are symlinks, hence ! -type d.
for dir in "$@"; do
    find -H "$dir" ! -type d ! -path '*/.git/*' \
        \( -name '*~' -o -name '#*#' -o -name '.#*' \) -print $action
done
