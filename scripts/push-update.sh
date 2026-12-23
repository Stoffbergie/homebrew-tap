#!/bin/sh
set -eu

max_attempts=10

for attempt in $(seq "$max_attempts"); do
  git pull --rebase
  if git push; then
    exit 0
  fi
  sleep 1
done

echo "Push still rejected after $max_attempts attempts" >&2
exit 1
