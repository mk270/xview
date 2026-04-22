#!/bin/bash

# This script simply represents steps which appear to compile olvwm from
# a clean source distribution on Ubuntu; the instructions in the README files
# didn't seem to work.

set -eu
cd $(dirname $0)

BUILD=../build

clean-and-configure () {
	autoreconf -fi
	make -k distclean || true
	./configure --prefix=$(realpath $BUILD)
}

(cd xview-3.2p1.4 && clean-and-configure)

make xviewauto
make olvwmauto

