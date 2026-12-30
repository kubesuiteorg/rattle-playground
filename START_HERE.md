# Rattle course setup (quick)

Runs in Chrome with GitHub Codespaces. No local install.

This version downloads a **prebuilt, unofficial** compiler from github.com/Divij-Bhoj/rattle-playground (not Anthropic) instead of building for 7.5 hours. Get your organisation's approval first.

1. Push this folder to your GitHub repository.
2. **Code > Codespaces > Create codespace** (4-core).
3. Wait for setup to finish.
4. Run:

       bash scripts/lecture.sh hello_world

The first run takes about 25 minutes or more, because it checks the standard library. Then:

    bash scripts/lecture.sh even_or_odd
    bash scripts/lecture.sh basics

To add a lesson, copy a folder in `starter/lectures/`, rename it, change `name` in its `BUILD.bazel`, and edit `src/main.rt`.

To build from source instead, remove `&& bash scripts/fetch.sh` from `.devcontainer/devcontainer.json` before creating the codespace, then run `make build-bg`.
