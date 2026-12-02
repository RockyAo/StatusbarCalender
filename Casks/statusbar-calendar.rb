cask "statusbar-calendar" do
  version "1.0.0"
  sha256 "be8c027c938b2447a0def9465262dbdb4f1aabc14ed6a2eadf0c9b0e85f3f09b"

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
