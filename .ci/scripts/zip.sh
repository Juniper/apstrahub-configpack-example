#!/usr/bin/env bash

#  Copyright (c) Juniper Networks, Inc., 2025-2025.
#  All rights reserved.
#  SPDX-License-Identifier: MIT

set -euf -o pipefail

TMPDIR=$(mktemp -d)

[ -e LICENSE ] && cp LICENSE $TMPDIR
[ -e LICENSE.txt ] && cp LICENSE.txt $TMPDIR
[ -e README.md ] && cp README.md $TMPDIR
[ -d docs ] && cp -r docs $TMPDIR
[ -d tofu ] && cp -r tofu $TMPDIR

ZIP_FILE_NAME="${$GITHUB_REPOSITORY/\//__}__${GITHUB_REF_NAME}.zip"

(cd "$TMPDIR"; zip "$ZIP_FILE_NAME" *)

ls -l "${ZIP_FILE_NAME}"