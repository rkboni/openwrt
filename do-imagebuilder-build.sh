#!/bin/sh

if [ -z "$1" ]; then
	echo
	echo $0 \<target\>
	exit 1
fi

TARGET=$1
scripts/feeds update -a && scripts/feeds install -a

cp config-imagebuilder-${TARGET} .config
make defconfig

make IGNORE_ERRORS=m V=sc -j$(($(nproc)+1)) world
