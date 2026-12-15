# 🌅 Insomnia

A simple macOS menu bar app for `caffeinate`

|                                 |                                |
| ------------------------------- | ------------------------------ |
| ![sunrise](docs/icon-light.png) | ![sunrise](docs/icon-dark.png) |

- ⏯️ **Start** — stay awake until you stop it
- ⏲️ **Run For** — 15 minutes up to 8 hours
- ⏱️ **Run Until** — any of the next 12 whole hours
- 🖥️ **Keep Display On** — adds `-d` (display stays on, not just the system)

## Screenshots

|                                                  |                                                     |                                                 |
| ------------------------------------------------ | --------------------------------------------------- | ----------------------------------------------- |
| ![Screenshot running](docs/screenshot-start.png) | ![Screenshot not running](docs/screenshot-stop.png) | ![Contact support](docs/screenshot-support.png) |

---

## Development

```sh
script/test     # Swift Testing
script/format   # swift format
script/lint     # swift format lint + SwiftLint
script/build    # build/Insomnia.app
script/run      # build and launch
```

### Releasing

1. Copy `.env.example` to `.env` and fill in your signing identity and notarytool profile.
2. Bump `CFBundleShortVersionString` in `Resources/Info.plist` and add a dated `## [x.y.z] - YYYY-MM-DD` section to `CHANGELOG.md`.
3. `script/package` — build, sign, notarize, and staple `build/Insomnia.zip`. Test that zip.
4. `script/release` — check, confirm, then push `main`, tag `vx.y.z`, and publish a GitHub release with the zip and changelog notes. Refuses versions that are already tagged or released. `--dry-run` checks without publishing.

## License

[Public Domain, CC0.](LICENSE.md)

Your heart is as free as the air you breathe.
The ground you stand on is liberated territory.

In legal text, Insomnia is dedicated to the public domain using
[Creative Commons — CC0 1.0 Universal](https://creativecommons.org/publicdomain/zero/1.0).
