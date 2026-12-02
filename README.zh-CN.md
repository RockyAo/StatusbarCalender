<div align="center">

# 📅 StatusbarCalendar

**macOS 菜单栏日历 · 农历 · 法定节假日 · 系统日历事件**

[English](README.md) | 简体中文

[![Platform](https://img.shields.io/badge/platform-macOS%2014%2B-blue)](https://www.apple.com/macos/)
[![Swift](https://img.shields.io/badge/Swift-5-orange.svg)](https://swift.org)
[![SwiftUI](https://img.shields.io/badge/UI-SwiftUI%20%2B%20AppKit-ff69b4)](https://developer.apple.com/xcode/swiftui/)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/RockyAo/StatusbarCalender/pulls)

[![Release](https://img.shields.io/github/v/release/RockyAo/StatusbarCalender?include_prereleases&label=release)](https://github.com/RockyAo/StatusbarCalender/releases)
[![Downloads](https://img.shields.io/github/downloads/RockyAo/StatusbarCalender/total?color=blue)](https://github.com/RockyAo/StatusbarCalender/releases)
[![Stars](https://img.shields.io/github/stars/RockyAo/StatusbarCalender?style=social)](https://github.com/RockyAo/StatusbarCalender/stargazers)

零第三方依赖 · 农历由系统 `Calendar.chinese` 计算 · 节假日数据远程自动更新

</div>

<p align="center">
  <img src="docs/screenshot.png" width="420" alt="StatusbarCalendar 弹窗：月历 + 农历 + 节假日标记" />
</p>

---

## ✨ 功能

- 📆 **菜单栏实时日历**——年份 / 月日 / 星期 / 农历 / 时间自由组合，时间支持 12/24 小时制（显示时间时每秒刷新）
- 🌙 **完整农历**——农历日期、干支年、生肖、农历/公历节日（春节、端午、母亲节…）
- 🏖 **法定节假日**——放假绿色「休」、调休补班橙色「班」角标；数据远程更新，**改数据无需发版**
- 📆 **系统日历事件**（可选）——EventKit 读取，网格事件圆点 + 当日事件列表
- 🌗 **深浅色自适应**——全部强调色跟随系统外观
- 🚀 **开机自启**、周一/周日起始、左右滑动翻月

## 📦 安装

### Homebrew（推荐）

```bash
brew tap rockyao/sbc https://github.com/RockyAo/StatusbarCalender
brew install --cask statusbar-calendar
```

### 直接下载

到 [Releases](https://github.com/RockyAo/StatusbarCalender/releases) 下载 zip，解压拖入「应用程序」。

### 源码编译

```bash
git clone https://github.com/RockyAo/StatusbarCalender.git
open StatusbarCalender/StatusbarCalendar.xcodeproj   # Xcode 16+ / macOS 14+
```

## 🖥️ 菜单栏显示配置

设置里的开关自由组合，实时预览：

```
☑ 年份    ☑ 月日    ☐ 星期    ☑ 农历    ☑ 时间（24h）
          ↓
📅 2026年11月5日 周四 九月廿七 16:09
```

## 📡 节假日数据远程更新

数据即本仓库的 [`holidays.json`](StatusbarCalendar/Resources/holidays.json)，更新放假安排只需 `git push`，已安装的 app 在 24 小时内自动拉取（也可在设置中手动「检查更新」）。

```
国务院发布次年安排 → 改 holidays.json → git push
  → CDN 镜像（fastly.jsdelivr → cdn.jsdelivr → raw.githubusercontent 多源回退）
  → app 自动拉取 ✅                     ↘ 支持自定义数据源（Gitee 镜像 / 自有 OSS）
```

- 数据格式：`{ "2026": { "holidays": ["MM-DD"], "workdays": ["MM-DD"] } }`
- 全部数据源不可达时静默使用内置数据，离线无感
- 自建数据服务见 [deploy/](deploy/README.md)（Docker 一键部署：定时拉取 + Caddy 自动 HTTPS）

## 🏗️ 架构

```
StatusbarCalendar/
├── StatusbarCalendarApp.swift   # SwiftUI App 入口
├── AppDelegate.swift            # NSStatusItem + NSPopover 宿主
├── AppState.swift               # 全局状态与设置（UserDefaults 持久化）
├── Models/DayInfo.swift         # 日期格子模型
├── Services/
│   ├── LunarCalendar.swift      # 农历/干支/生肖/节日（系统 Calendar.chinese）
│   ├── HolidayDatabase.swift    # 节假日：内置兜底 + 远程覆盖 + 多源回退
│   ├── CalendarManager.swift    # 月份网格构建
│   └── EventStoreManager.swift  # EventKit 日历事件
├── Views/                       # 面板 / 网格 / 格子 / 事件列表 / 设置
└── Resources/holidays.json      # 节假日数据（远程可更新）
```

## 🛠️ 开发

```bash
xcodebuild -project StatusbarCalendar/StatusbarCalendar.xcodeproj \
  -scheme StatusbarCalendar -configuration Release build
```

发布：推送 `v*` tag 触发 [Release 流水线](.github/workflows/release.yml)——自动构建、签名（配置 Developer ID 密钥后含公证 + staple）、发布 Release、回填 Homebrew cask。

## 📄 License

[MIT](LICENSE) © RockyAo
