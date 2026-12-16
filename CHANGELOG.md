# Changelog

## 0.0.1

- Added: The C++/Qt client of the content REST API `/api/content/v1`, generated from the kernel's core contract
  (OpenAPI 3.1, schema da5fb4df49c5) with OpenAPI Generator 7.17.0.
- Added: CI validates the contract, checks that the generated client is current and builds it; the Contract workflow
  regenerates it from the kernel's current contract and opens a pull request.
