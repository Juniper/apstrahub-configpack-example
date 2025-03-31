#!/usr/bin/env bash

#  Copyright (c) Juniper Networks, Inc., 2025-2025.
#  All rights reserved.
#  SPDX-License-Identifier: MIT

set -euf -o pipefail
set -x

if ! [[ "$GITHUB_REF_TYPE" == "tag" ]]
then
  echo "GITHUB_REF_TYPE is $GITHUB_REF_TYPE"
  echo "not generating a release"
  exit 1
fi

if ! [[ "$GITHUB_REF_NAME" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
then
  echo "tag is $GITHUB_REF_NAME"
  echo "not generating a release"
  exit 2
fi

TMPDIR=$(mktemp -d)

[ -e LICENSE ] && cp LICENSE $TMPDIR
[ -e LICENSE.txt ] && cp LICENSE.txt $TMPDIR
[ -e README.md ] && cp README.md $TMPDIR
[ -d docs ] && cp -r docs $TMPDIR
[ -d tofu ] && cp -r tofu $TMPDIR

BUILD_DIR=/tmp/build
mkdir "$BUILD_DIR"

ZIP_FILE_NAME="$BUILD_DIR/${GITHUB_REPOSITORY/\//__}__${GITHUB_REF_NAME}.zip"
(cd "$TMPDIR"; ls -l; zip -r "$ZIP_FILE_NAME" .)

SIG_FILE_NAME="${ZIP_FILE_NAME}.sig"
gpg --output "$SIG_FILE_NAME" --detach-sig "$ZIP_FILE_NAME"

ls -l "$BUILD_DIR"

ls -l "$ZIP_FILE_NAME"
base64 < "$ZIP_FILE_NAME"
echo
ls -l "$SIG_FILE_NAME"
base64 < "$SIG_FILE_NAME"

echo "ZIP_FILE_NAME=${ZIP_FILE_NAME}" >> "$GITHUB_ENV"
