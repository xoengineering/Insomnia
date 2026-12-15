# Insomnia

A dead simple macOS menu bar app for `caffeinate`.

- **Start** — stay awake until you stop it
- **Run For** — 15 minutes up to 8 hours
- **Run Until** — any of the next 12 whole hours
- **Keep Display On** — adds `-d` (display stays on, not just the system)

The menu bar icon is a sunrise: outlined when idle, filled while awake.
`caffeinate` watches Insomnia's process (`-w`), so quitting the app ends the session.

## Development

```sh
script/test     # Swift Testing
script/format   # swift format
script/lint     # swift format lint + SwiftLint
script/build    # build/Insomnia.app
script/run      # build and launch
```
