cask "baixar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.4"
  sha256 arm:   "c0a360f8309ba09708f1ba83f146a247c7fba1ada5821d0df8c19355de3212f6",
         intel: "5b25724abf3e25f27cbc7423ea7e1750b9ad9132ca0f60554b027fd846293a2f"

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
