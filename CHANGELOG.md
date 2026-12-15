# Changelog

## [Unreleased]

### Fixed

- Menu item icons missing since targeting macOS 27

## [1.0.0] - 2026-12-15

### Added

- Menu bar app wrapping `caffeinate` with Start/Stop, Run For, Run Until, and Keep Display On
- Sunrise menu bar icon (`sun.horizon` exported from SF Symbols as SVG, sized to match other menu bar icons), filled while keeping the Mac awake
- Checkmark on the active Run For / Run Until choice
- SF Symbol icons on menu items, filled/alternate variants while active
- Toggling Keep Display On mid-session keeps the session's original end time
- App icon (Icon Composer) with light, dark, and tinted variants
- Version and Support (GitHub repo) menu items

### Changed

- Require macOS 27
