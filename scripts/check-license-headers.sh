#!/usr/bin/env bash

# SPDX-FileCopyrightText: Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
# SPDX-License-Identifier: Apache-2.0

set -euo pipefail

readonly COPYRIGHT_HEADER="SPDX-FileCopyrightText: Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved."
readonly LICENSE_HEADER="SPDX-License-Identifier: Apache-2.0"

status=0

while IFS= read -r -d '' file; do
  case "$file" in
    dist/*)
      continue
      ;;
    src/mixins/d3.box.js | src/utils/mapbox-ported-functions.js)
      # Vendored files retain their upstream notices in NOTICE.
      continue
      ;;
  esac

  header="$(head -n 10 "$file")"

  if [[ "$header" != *"$COPYRIGHT_HEADER"* ]] ||
    [[ "$header" != *"$LICENSE_HEADER"* ]]; then
    echo "Missing or invalid license header: $file" >&2
    status=1
  fi
done < <(
  git ls-files -z \
    "*.css" \
    "*.js" \
    "*.scss" \
    "*.sh" \
    "*.yaml" \
    "*.yml"
)

if [[ "$status" -ne 0 ]]; then
  echo "License header check failed." >&2
  exit "$status"
fi

echo "All checked files have valid license headers."
