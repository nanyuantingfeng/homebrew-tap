cask "baixar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.3"
  sha256 arm:   "1069f2fb4af68424aba82095be11fb1a13e1b3c6e8b08daa6dff80ca622d801e",
         intel: "0159f045521cf24d951cfab389d6f557ef824528136b0175b34b8f540403d705"

  url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/Baixar-v#{version}-macos-#{arch}.app.zip"
  name "Baixar"
  desc "Native pure-Rust macOS Liquid Glass system tray download manager"
  homepage "https://github.com/nanyuantingfeng/baixar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Baixar.app"
  binary "#{appdir}/Baixar.app/Contents/MacOS/baixar"

  uninstall quit: "app.baixar.Baixar"

  zap trash: [
    "~/Library/Application Support/app.baixar.Baixar",
    "~/Library/Caches/app.baixar.Baixar",
    "~/Library/Preferences/app.baixar.Baixar.plist",
  ]
end
