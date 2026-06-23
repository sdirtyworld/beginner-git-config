# beginner-git-config

A small, beginner-friendly Git configuration. It enables rebase pulls, color output, pruning, and a few aliases that are safe to learn with.

The catalog in `config/profiles.toml` explains the profiles. Export the active keys as CSV:

```sh
./bin/git-config-export .gitconfig out
```

Check the config and TOML catalog:

```sh
./tests/check.sh
```
