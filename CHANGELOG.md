# Changelog

All notable changes to **ThemeModifier Reforged** are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- **Reforged Edition (`v4.0.0`)**: Forked and modernized under **NiteForge** (`ThemeModifier Reforged`, MIT License, preserving original Extension ID `playnite-thememodifier-plugin` and full attribution to `Lacro59`).
- **Modern SDK-Style Build & CI**: Converted `ThemeModifier.csproj` to SDK-style `net462`, added `build.ps1`, `.github/workflows/build.yml`, `CONTRIBUTORS.md`, `.github/FUNDING.yml`, and NiteForge branding assets.

### Fixed
- **Prevent Icon Frame PNG File Locks**: Loaded icon frame/shape bitmaps with `BitmapCacheOption.OnLoad` and `.Freeze()` so resource PNGs are never locked on disk and render faster across WPF threads.
- **Guarded `OnlyEditConstant` State**: Wrapped `OpenSettingsView()` in `try/finally` so `OnlyEditConstant` can never get stuck enabled if the dialog throws.
