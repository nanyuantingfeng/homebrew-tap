cask "broom" do
  version "0.0.1"
  sha256 "46178544bb3321d2e09f4874ec301e38c0e84a5c5a29a5acf3fc2a0671a492fe"

  url "https://github.com/nanyuantingfeng/broom/releases/download/v#{version}/Broom-#{version}.dmg"
  name "Broom"
  desc "Fast, honest disk-space and macOS maintenance tool built in Rust and GPUI"
  homepage "https://github.com/nanyuantingfeng/broom"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Broom.app"
  binary "#{appdir}/Broom.app/Contents/Helpers/broom"

  uninstall quit:      "com.broom.Broom",
            launchctl: "com.broom.Broom.helper"

  zap trash: [
    "~/Library/Application Support/Broom",
    "~/Library/Caches/com.broom.Broom",
    "~/Library/Preferences/com.broom.Broom.plist",
  ]
end
