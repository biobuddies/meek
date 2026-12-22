#!/usr/bin/env bash
start='(^|[\r\n]+)(---[\r\n]+)?'
credit='(generated|created|made|powered|written) (by|with|using) '
link='([\r\n]+https?://\S+)?'
session='Claude-Session: https://claude\.ai/code/session_[[:alnum:]_-]+'
ad="($session|🤖 Generated with Claude Code)"
sed -Ez "
    :again
    s@$start(🤖 +|[_*]+)${credit}[^\n]+$link\s*\$@@I
    s@$start$credit(\[|https?://)[^\n]+$link\s*\$@@I
    s@(^|[\r\n]+)(---[\r\n]+|\r?\n)${credit}[^\n]+$link\s*\$@@I
    s@$start$ad\s*\$@@I
    s@^${ad}[[:blank:]]*[\r\n]+@@I
    s@[\r\n]+${ad}[[:blank:]]*(\r?\n)@\2@I
    t again
"
