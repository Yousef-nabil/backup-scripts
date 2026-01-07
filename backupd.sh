#!/bin/bash
if [ $# -lt 4 ]; then
  echo "Usage: $0 <source_dir> <backup_dir> <interval_seconds> <max_backups>"
  exit 1
fi
if [ ! -d "$1" ]; then
  echo "Error: First argument ($1) is not a valid directory."
  exit 1
fi

if [ ! -d "$2" ]; then
  echo "Error: Second argument ($2) is not a valid directory."
  exit 1
fi
if ! [[ $3 =~ ^[0-9]+$ ]]; then
  echo "Error: Third argument (interval_seconds) must be a number."
  exit 1
fi

if ! [[ $4 =~ ^[0-9]+$ ]]; then
  echo "Error: Fourth argument (max_backups) must be a number."
  exit 1
fi

touch "$2/.directory-info.new"
ls -lR "$1" > "$2/.directory-info.new"

if [ ! -f "$2/.directory-info.last" ]; then
  echo "Creating initial .directory-info.last"
  touch "$2/.directory-info.last"
fi

while true; do
  touch "$2/.directory-info.new"
  ls -lR "$1" > "$2/.directory-info.new"

  cmp -s "$2/.directory-info.new" "$2/.directory-info.last"
  if [ $? -eq 0 ]; then
    echo "Files are the same"
    sleep "$3"
  else
    echo "Files are different"
    timestamp=$(date +"%Y-%m-%d-%H-%M-%S")
    cp -rp "$1" "$2/$timestamp"
    cp "$2/.directory-info.new" "$2/.directory-info.last"

    oldest=""
    c=0
    for item in $(ls "$2"); do
      if [[ "$item" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}-[0-9]{2}-[0-9]{2}-[0-9]{2}$ ]]; then
        ((c++))
        if [[ -z "$oldest" || "$item" < "$oldest" ]]; then
          oldest="$item"
        fi
      fi
    done

    if [ "$c" -gt "$4" ]; then
      echo "Removing oldest backup: $oldest"
      rm -rf "$2/$oldest"
    fi

    sleep "$3"
  fi
done