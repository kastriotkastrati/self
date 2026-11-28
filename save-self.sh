#!/bin/bash


self_dir=$(dirname "$(readlink -f "${BASH_SOURCE[0]:-$0}")")

run_save() (
  cd "$self_dir" || exit 1
  git config core.hooksPath .githooks
  parsed_date=$(date +"%a, %d %B, %y, %H:%M")
  git add . && git commit -m "save: $parsed_date" && git pull --rebase && git push
)

run_save
