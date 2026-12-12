cask "baixar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.1"
  sha256 arm:   "702a893d147b8bf88941471fccb16c3b7aaad0dd63bb078b8c292a2e276b3dd8",
         intel: "00d30ff872afcc3e068d26f81a47f07ed513dedd2f2423a3d2d4790c052bd860"

  url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/Baixar-v#{version}-macos-#{arch}.app.zip"
  name "Baixar"
  desc "Native pure-Rust macOS Liquid Glass system tray download manager"
  homepage "https://github.com/nanyuantingfeng/baixar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Baixar.app"
  binary "#{appdir}/Baixar.app/Contents/MacOS/baixar"

  uninstall quit: "app.baixar.Baixar"

  zap trash: [
    "~/Library/Application Support/app.baixar.Baixar",
    "~/Library/Caches/app.baixar.Baixar",
    "~/Library/Preferences/app.baixar.Baixar.plist",
  ]
end
