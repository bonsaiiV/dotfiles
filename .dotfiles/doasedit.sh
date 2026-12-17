#!/usr/bin/env bash

set -eu


tmp="/tmp/$(tr -dc A-Za-z0-9 </dev/urandom | head -c12)-${2##*/}"
if [ ! -e $2 ]; then
	touch $tmp
	mode=644
	own="root:root"
else
	mode=$(stat -c '%a' "$2")
	own=$(stat -c '%u:%g' "$2")
	cp "$2" "$tmp"
fi

chmod 600 "$tmp"
chown "$DOAS_USER:" "$tmp"

runuser -u "$DOAS_USER" -- $1 "$tmp"

if [ -s $tmp -o -e $2 ]; then
	mv "$tmp" "$2"
	chmod $mode "$2"
	chown $own "$2"
fi
