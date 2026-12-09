#!/usr/bin/env bash

confirmed=0

for arg; do
  case "$arg" in
  -y | --yes)
    confirmed=1
    ;;

  *)
    echo "unexpected argument: $arg" >&2
    exit 2
    ;;
  esac
done

repos=(*/.git)

if ((confirmed)); then
  for repo in "${repos[@]}"; do
    rm -rf "${repo%.git}"
  done
else
  printf "Run this script with --yes to delete the following directories:\n\n"

  for repo in "${repos[@]}"; do
    printf "%s\n" "${repo%.git}"
  done
fi
