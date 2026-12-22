#!/usr/bin/env bash
start='(^|[\r\n]+)(---[\r\n]+)?'
credit='(generated|created|made|powered|written) (by|with|using) '
link='([\r\n]+https?://\S+)?'
sed -Ez "
    :again
    s@$start(🤖 +|[_*]+)${credit}[^\n]+$link\s*\$@@I
    s@$start$credit(\[|https?://)[^\n]+$link\s*\$@@I
    s@(^|[\r\n]+)(---[\r\n]+|\r?\n)${credit}[^\n]+$link\s*\$@@I
    t again
"
