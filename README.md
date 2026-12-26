# Research tools for Homebrew

Install [sjobs](https://github.com/pu-shd/sjobs) to run research workloads on Slurm or dedicated computers from your Mac.

```sh
brew install pu-shd/tap/sjobs
sjobs --version
sjobs update --check
```

Review the formula before granting Homebrew trust. Upgrade with `brew upgrade pu-shd/tap/sjobs` or `sjobs update`. Uninstall with `brew uninstall pu-shd/tap/sjobs`. Your private settings remain on disk. See the [researcher quick start](https://github.com/pu-shd/sjobs#readme).

## Maintaining the formula

Copy `build/sjobs.rb` from the published version of the sjobs project into `Formula/`. Each release uses a versioned URL and SHA-256. Changes go through a PR.

To check a fresh clone, install Make, Ruby 3+, Python 3.11+ and uv 0.14.0. Run `uv sync --locked` and `make check`. The checks use a project-local virtual environment and download the public archive for verification. No credentials or environment variables are needed. On a Mac with Homebrew, install the formula, run `brew test pu-shd/tap/sjobs` and check `sjobs update --check --json`.
