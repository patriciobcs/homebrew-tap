cask "macup" do
  version "1.1.1"
  sha256 "929716359913483c681454feb7eaf5cc717eef4a200ce5dfd16e460f53d4a2eb"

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
