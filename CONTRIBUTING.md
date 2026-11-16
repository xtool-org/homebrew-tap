# Development

`./scripts/update-casks.sh` will automatically update the casks to the latest releases and commit. It can be run on CI via the [update.yml](https://github.com/xtool-org/homebrew-tap/actions/workflows/update.yml) workflow.

The xtool repo is configured to automatically trigger `update.yml` when a new tag is pushed, so it shouldn't usually require manual invocation.
