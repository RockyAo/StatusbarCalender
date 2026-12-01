cask "statusbar-calendar" do
  version "2.1.0"
  sha256 "PLACEHOLDER_UPDATED_BY_RELEASE_WORKFLOW"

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
