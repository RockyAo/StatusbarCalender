cask "statusbar-calendar" do
  version "1.0.0"
  sha256 "47a1ca054565209681baa7f040c9ac3229df6d8f20cdb4f8903f8cf0553e4426"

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
