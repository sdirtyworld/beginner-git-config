# CSV exports

`bin/git-config-export` reads the main `.gitconfig` and writes `out/git-config.csv`.

## Columns

- `key`: section and variable joined by a dot, e.g. `pull.rebase`.
- `value`: trimmed value, quoted as a CSV field.

## Example

```sh
./bin/git-config-export .gitconfig out
head -n 4 out/git-config.csv
```

```csv
key,value
init.defaultBranch,"main"
pull.rebase,"true"
color.ui,"auto"
```

## Notes

- Inline comments starting with `#` are ignored.
- Empty lines and unknown lines are skipped.
- Output directory is created when missing.
- The script does not modify `.gitconfig`.
