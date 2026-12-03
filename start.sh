#!/bin/bash
if [ -z "$TERM_USER" ] || [ -z "$TERM_PASS" ]; then
  echo "ERROR: TERM_USER and TERM_PASS environment variables must be set."
  exit 1
fi

exec ttyd -W \
  -p "${PORT:-10000}" \
  -c "${TERM_USER}:${TERM_PASS}" \
  -t fontSize=15 \
  -t disableLeaveAlert=true \
  tmux new -A -s main
