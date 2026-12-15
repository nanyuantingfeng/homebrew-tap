cask "broom" do
  version "0.0.3"
  sha256 "a267294f6eef6c9097cce14d1ac7717f370f0183c2415badc2c4b63c378bbd35"

  url "https://github.com/nanyuantingfeng/broom/releases/download/v#{version}/Broom-#{version}.dmg"
  name "Broom"
  desc "Fast, honest disk-space and macOS maintenance tool built in Rust and GPUI"
  homepage "https://github.com/nanyuantingfeng/broom"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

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
