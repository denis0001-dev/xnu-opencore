# ocvalidate

Checks a HakiOS OpenCore `config.plist`, as OpenCorePkg's ocvalidate checks OpenCore's.

```bash
python3 Utilities/ocvalidate/ocvalidate.py out/NAME/EFI/OC/config.plist    # the config, and the files it names
python3 Utilities/ocvalidate/ocvalidate.py out/NAME/EFI                    # the same
python3 Utilities/ocvalidate/ocvalidate.py Docs/Sample.plist               # a config alone: keys, types, values
```

Each problem is one line, `ERROR` or `warning`, naming the key as `Section > Key`. An error stops `opencore boot`;
a warning does not. The exit code is the number of errors: 0 means ready. `opencore validate EFI` runs the same checks.
What each check means: [Docs/Configuration.md](../../Docs/Configuration.md), "What validation checks".
