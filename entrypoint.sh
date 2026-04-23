#!/bin/sh
set -e

if [ "$#" -eq 0 ]; then
  exec nono run --profile opencode \
    --read /root/.opencode/bin \
    --allow /work \
    --allow /root/.config/opencode \
    --allow /root/.cache/opencode \
    --allow /root/.local/share/opencode \
    --allow /root/.local/share/opentui \
    --allow /root/.local/state/opencode \
    -- opencode
fi

exec nono run --profile opencode \
  --read /root/.opencode/bin \
  --allow /work \
  --allow /root/.config/opencode \
  --allow /root/.cache/opencode \
  --allow /root/.local/share/opencode \
  --allow /root/.local/share/opentui \
  --allow /root/.local/state/opencode \
  -- "$@"
