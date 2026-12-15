cask "broom" do
  version "0.0.4"
  sha256 "e60e4e9278be51ab1921ba81ae94d3460519cf3d39a338c48a76970e23b0b197"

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
