# Changelog

## Unreleased

- Added: The HaikuPorts recipe of 0.0.2 (`haikuports/dev-libs/exponentialcms_client_qt/`), with the checksum of the
  tag archive v0.0.2.

## 0.0.2

- Updated: The client is generated from the kernel's core contract `share/api/exponential-core.openapi.json`
  (schema `32822b8b68a6`, published by se7enxweb/exponential since `d867300022`, before `da5fb4df49c5`), the read API
  with the editorial, media and access feature sets. The scripts take `CONTRACT=core|extended` (default core).
- Added: The operations of the editorial, media and access feature sets: drafts, versions, diff, locks, locations,
  translations, approval, scheduling, preview tokens, uploads, image aliases and focal points, access checks.
- Updated: `GET /resolve` takes `urlAlias`; `path` is deprecated and still accepted.
- Updated: `Content` is one object schema instead of an `allOf`, every cacheable GET takes `If-None-Match`, and eztags
  fields carry `<field>_tags`.
- Updated: CI checks the newest HaikuPorts recipe when the version being prepared has none yet: a recipe carries the
  checksum of its version's tag archive, so the 0.0.2 recipe follows the tag v0.0.2.
- Fixed: `cmake --install` installs the headers: the generated install rule named `${HEADER_FILES}`, which OpenAPI
  Generator's cpp-qt-client template never sets, so no header was installed. `scripts/generate.sh` sets it to the
  generated headers after every generation; CI installs into a prefix and checks the headers and the CMake package.
- Added: A HaikuPorts recipe (`haikuports/dev-libs/exponentialcms_client_qt/`) that builds 0.0.1 as a shared library
  against Qt 6 from HaikuPorts; CI cross-compiles the client for Haiku R1/beta5 x86_64 the same way.

## 0.0.1

- Added: The C++/Qt client of the content REST API `/api/content/v1`, generated from the kernel's core contract
  (OpenAPI 3.1, schema da5fb4df49c5) with OpenAPI Generator 7.17.0.
- Added: CI validates the contract, checks that the generated client is current and builds it; the Contract workflow
  regenerates it from the kernel's current contract and opens a pull request.
