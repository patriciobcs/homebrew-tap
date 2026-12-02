cask "macup" do
  version "1.2.2"
  sha256 "f284da873701c8e46ce9629f007196b4b66bee329b5ff44621cd8476da39bd23"

  url "https://github.com/patriciobcs/macup/releases/download/v#{version}/MacUp.dmg"
  name "MacUp"
  desc "Keep your command-line tools up to date, from the menu bar"
  homepage "https://github.com/patriciobcs/macup"

  depends_on macos: :sonoma

  app "MacUp.app"
  binary "#{appdir}/MacUp.app/Contents/MacOS/MacUp", target: "macup"

  zap trash: [
    "~/Library/Application Support/Macup",
    "~/Library/Preferences/io.github.patriciobcs.macup.plist",
  ]
end
