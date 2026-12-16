#!/usr/bin/env bash
# Generates the client from schema/exponential-core.openapi.json with OpenAPI Generator (the pinned image below).
# Never edit the generated files: change the generator settings in openapi-generator.yaml and run this again.
set -euo pipefail
cd "$(dirname "$0")/.."
IMAGE=docker.io/openapitools/openapi-generator-cli:v7.17.0
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" "$IMAGE" generate --skip-validate-spec \
  -i /w/schema/exponential-core.openapi.json -g cpp-qt-client -c /w/openapi-generator.yaml -o /w/.
