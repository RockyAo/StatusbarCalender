cask "statusbar-calendar" do
  version "1.0.0"
  sha256 "29141f441397f7a764e10dffa96f6287bddbba770023f6bd1f0c7716109a74b9"

  url "https://github.com/RockyAo/StatusbarCalender/releases/download/v#{version}/StatusbarCalendar-#{version}.zip"
  name "StatusbarCalendar"
  desc "Menu-bar calendar with Chinese lunar calendar, statutory holidays and EventKit events"
  homepage "https://github.com/RockyAo/StatusbarCalender"

  depends_on macos: ">= :sonoma"

  app "StatusbarCalendar.app"

  zap trash: [
    "~/Library/Application Support/StatusbarCalendar",
    "~/Library/Preferences/com.rockyao.statusbar-calendar.plist",
  ]
end
