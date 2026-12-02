<div align="center">

# 📅 StatusbarCalendar

**A macOS menu-bar calendar with Chinese lunar calendar, statutory holidays & EventKit events**

English | [简体中文](README.zh-CN.md)

[![Platform](https://img.shields.io/badge/platform-macOS%2014%2B-blue)](https://www.apple.com/macos/)
[![Swift](https://img.shields.io/badge/Swift-5-orange.svg)](https://swift.org)
[![SwiftUI](https://img.shields.io/badge/UI-SwiftUI%20%2B%20AppKit-ff69b4)](https://developer.apple.com/xcode/swiftui/)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/RockyAo/StatusbarCalender/pulls)

[![Release](https://img.shields.io/github/v/release/RockyAo/StatusbarCalender?include_prereleases&label=release)](https://github.com/RockyAo/StatusbarCalender/releases)
[![Downloads](https://img.shields.io/github/downloads/RockyAo/StatusbarCalender/total?color=blue)](https://github.com/RockyAo/StatusbarCalender/releases)
[![Stars](https://img.shields.io/github/stars/RockyAo/StatusbarCalender?style=social)](https://github.com/RockyAo/StatusbarCalender/stargazers)

Zero third-party dependencies · Lunar calendar computed natively via `Calendar.chinese` · Holiday data updates over the air

</div>

<p align="center">
  <img src="docs/screenshot.png" width="360" alt="StatusbarCalendar popover showing the lunar calendar with statutory holiday badges" />
</p>

---

## ✨ Features

- 📆 **Live menu-bar text** — freely combine year / date / weekday / lunar date / clock (12- or 24-hour; refreshes every second when the clock is shown)
- 🌙 **Full Chinese lunar calendar** — lunar dates, sexagenary year & zodiac, lunar/solar festivals (Spring Festival, Dragon Boat, Mother's Day…)
- 🏖 **Statutory holidays** — green "休" (day off) / orange "班" (make-up workday) badges; data updates over the air — **no app release needed**
- 📆 **System calendar events** (optional) — via EventKit, with grid dots and a day agenda
- 🌗 **Dark & light modes** — all accent colors adapt to the system appearance
- 🚀 **Launch at login**, week starts Mon/Sun, swipe to change month

## 📦 Install

### Homebrew (recommended)

```bash
brew tap rockyao/sbc https://github.com/RockyAo/StatusbarCalender
brew install --cask statusbar-calendar
```

### Download

Grab a zip from [Releases](https://github.com/RockyAo/StatusbarCalender/releases), unzip and drop it into `/Applications`.

### Build from source

```bash
git clone https://github.com/RockyAo/StatusbarCalender.git
open StatusbarCalender/StatusbarCalendar.xcodeproj   # Xcode 16+ / macOS 14+
```

## 🖥️ Menu-bar format

Toggle each part independently in Settings, with a live preview:

```
☑ Year    ☑ Date    ☐ Weekday    ☑ Lunar    ☑ Clock (24h)
          ↓
📅 2026年11月5日 周四 九月廿七 16:09
```

## 📡 Over-the-air holiday data

The data is just [`holidays.json`](StatusbarCalendar/Resources/holidays.json) in this repo. When the State Council publishes next year's schedule, edit the file and `git push` — installed apps pick it up within 24 hours (or instantly via "Check for updates" in Settings).

```
New schedule announced → edit holidays.json → git push
  → CDN mirrors (fastly.jsdelivr → cdn.jsdelivr → raw.githubusercontent, with fallback)
  → apps auto-fetch ✅                     ↘ custom source supported (Gitee mirror / your own OSS)
```

- Format: `{ "2026": { "holidays": ["MM-DD"], "workdays": ["MM-DD"] } }`
- Falls back silently to the bundled data when offline
- Self-host the data service with [deploy/](deploy/README.md) (one-command Docker: scheduled pull + Caddy auto-HTTPS)

## 🏗️ Architecture

```
StatusbarCalendar/
├── StatusbarCalendarApp.swift   # SwiftUI app entry
├── AppDelegate.swift            # NSStatusItem + NSPopover host
├── AppState.swift               # Global state & settings (UserDefaults-backed)
├── Models/DayInfo.swift         # Day-cell model
├── Services/
│   ├── LunarCalendar.swift      # Lunar / sexagenary / zodiac / festivals
│   ├── HolidayDatabase.swift    # Holidays: bundled fallback + remote override
│   ├── CalendarManager.swift    # Month-grid builder
│   └── EventStoreManager.swift  # EventKit integration
├── Views/                       # Panel / grid / cells / agenda / settings
└── Resources/holidays.json      # Holiday data (OTA-updatable)
```

## 🛠️ Development

```bash
xcodebuild -project StatusbarCalendar/StatusbarCalendar.xcodeproj \
  -scheme StatusbarCalendar -configuration Release build
```

Releasing: push a `v*` tag to trigger the [release workflow](.github/workflows/release.yml) — build, codesign (Developer ID + notarization when secrets are configured; ad-hoc fallback otherwise), GitHub Release, and the Homebrew cask sha is bumped automatically.

## 📄 License

[MIT](LICENSE) © RockyAo
