#!/usr/bin/env bash
# Generates the client from schema/exponential-$CONTRACT.openapi.json with OpenAPI Generator (the pinned image below).
# Never edit the generated files: change the generator settings in openapi-generator.yaml and run this again.
set -euo pipefail
cd "$(dirname "$0")/.."
# CONTRACT=core|extended picks the kernel document (scripts/sync-contract.sh); default core
CONTRACT=${CONTRACT:-core}
case "$CONTRACT" in core|extended) ;; *) echo "FAIL CONTRACT=$CONTRACT: use core or extended" >&2; exit 1 ;; esac
IMAGE=docker.io/openapitools/openapi-generator-cli:v7.17.0
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" "$IMAGE" generate --skip-validate-spec \
  -i "/w/schema/exponential-$CONTRACT.openapi.json" -g cpp-qt-client -c /w/openapi-generator.yaml -o /w/.

# cpp-qt-client 7.17.0 installs ${HEADER_FILES} but never sets it, so "cmake --install" put no header anywhere (the
# Flatpak and snap builds of the Linux app copied them by hand). Set it to the generated headers, every time.
python3 - client/CMakeLists.txt <<'PY'
import sys
p = sys.argv[1]
s = open(p).read()
line = 'file(GLOB HEADER_FILES "${CMAKE_CURRENT_SOURCE_DIR}/*.h")\n'
if line not in s:
    s = s.replace('install(\n    FILES ${HEADER_FILES}', line + '\ninstall(\n    FILES ${HEADER_FILES}', 1)
    open(p, 'w').write(s)
PY
