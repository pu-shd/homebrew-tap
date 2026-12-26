# Repository Map

## Overview
Homebrew formulae for public research software.

## Architecture & Module Boundaries
Each Ruby file under Formula installs one independently released tool. Application behavior and test fixtures live in the upstream project.

## Key Invariants
Pin each artifact by exact version and SHA-256. Verify the published release before accepting an update. Keep the tap free of credentials, private URLs and generated build output.

## Deeper Docs
Read README.md for local checks. CI syntax checks run on Linux. Run formula installation and brew test on a local Mac.

## Out of Bounds
Never modify unrelated installed formulae or use a branch URL for a release artifact.
