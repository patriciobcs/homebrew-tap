cask "macup" do
  version "1.2.1"
  sha256 "612d314bec03552881510cabe3c1fc7121cc7a1b7e2bddb990c9df466e60474a"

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
