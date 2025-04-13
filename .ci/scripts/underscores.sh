#!/usr/bin/env bash

#  Copyright (c) Juniper Networks, Inc., 2025-2025.
#  All rights reserved.
#  SPDX-License-Identifier: MIT

set -euf -o pipefail

set -x

echo GITHUB_REPOSITORY is x ${GITHUB_REPOSITORY} x
[[ "$GITHUB_REPOSITORY" = *__* ]] && echo "GITHUB_REPOSITORY env var must not contain '__'"
IFS=\/ read -r -a PARTS <<< "$GITHUB_REPOSITORY"
[ ! ${#PARTS[@]} -eq 2 ] && echo "GITHUB_REPOSITORY env var should only have a single forward slash"
[[ "${PARTS[0]}" == *_ ]] && echo "GitHub org ID must not end with '_'"
[[ "${PARTS[1]}" == _* ]] && echo "GitHub repository name must not begin with '_'"
[[ "${PARTS[1]}" == *_ ]] && echo "GitHub repository name must not end with '_'"

echo foo