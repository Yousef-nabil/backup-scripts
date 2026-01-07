#!/bin/bash
if [ $# -lt 2 ]; then
  echo "Usage: $0 <backup_dir> <restore_dir>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "$1 does not exist"
  exit 1
fi

if [ ! -d "$2" ]; then
  echo "$2 does not exist"
  exit 1
fi

currentIndex=0
source=$(ls -lR "$1" | sed "s|$1||g")
backups=()
for dir in "$2"/*/; do
  dir_name=$(basename "$dir")
  backups+=("$dir_name")
done

c=0
f=0
for item in "${backups[@]}"; do
  temp=$(ls -lR "$2/$item" | sed "s|$2/$item||g")
  if [[ "$temp" == "$source" ]]; then
    f=1
    break
  fi
  ((c++))
done
if [[ "$f" -eq 0 ]]; then
echo "No matching backup found for current state"
  exit 1
fi





while true; do
  echo "Choose an option:"
  echo "1"
  echo "2"
  echo "3"

  read -p "Enter your choice (1/2/3): " choice

  case $choice in
    1)
      if (( c-1 < 0 )); then
        echo "Unavailable: no previous backup"
      else
        rm -rf "$1"/*
        cp -rp "$2/${backups[$((c-1))]}"/* "$1"
        c=$((c-1))
      fi
      ;;
    2)
      if (( c+1 >= ${#backups[@]} )); then
        echo "Unavailable: no next backup"
      else
        rm -rf "$1"/*
        cp -rp "$2/${backups[$((c+1))]}"/* "$1"
        c=$((c+1))
      fi
      ;;
    3)
      exit 0
      ;;
    *)
      echo "Invalid input."
      ;;
  esac
done

