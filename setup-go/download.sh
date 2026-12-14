#!/usr/bin/env bash

for delay in 2 4; do
  if go mod download; then
    exit 0
  fi
  echo "go mod download failed. Retrying in ${delay}s." >&2
  sleep "$delay"
done

go mod download
