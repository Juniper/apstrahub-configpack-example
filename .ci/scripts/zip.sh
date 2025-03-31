#!/usr/bin/env bash

#  Copyright (c) Juniper Networks, Inc., 2025-2025.
#  All rights reserved.
#  SPDX-License-Identifier: MIT

set -euf -o pipefail

set -x

TMPDIR=$(mktemp -d)

[ -e LICENSE ] && cp LICENSE.txt $TMPDIR
[ -e LICENSE.txt ] && cp LICENSE.txt $TMPDIR
[ -e README.md ] && cp README.md $TMPDIR
[ -d docs ] && cp -r docs $TMPDIR
[ -d tofu ] && cp -r tofu $TMPDIR

(cd "$TMPDIR"; zip foo.zip LICENSE.txt README.md docs tofu)

ls -l "$TMPDIR/foo.zip"