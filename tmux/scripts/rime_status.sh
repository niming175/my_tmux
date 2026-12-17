#!/usr/bin/env bash
if ! defaults read com.apple.HIToolbox AppleSelectedInputSources 2>/dev/null | grep -q "im.rime.inputmethod.Squirrel"; then
    printf '#[bg=#ffffff,fg=#ff6600,bold] En #[default]'
    exit 0
fi

STATUS="中"
if [ -f /tmp/rime_ascii_mode ]; then
    STATUS=$(cat /tmp/rime_ascii_mode)
fi

if [ "$STATUS" = "En" ]; then
    printf '#[bg=#ffffff,fg=#ff6600,bold] En #[default]'
else
    printf '#[bg=#ff6600,fg=#ffffff,bold] 中 #[default]'
fi
