cask "baixar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.2"
  sha256 arm:   "c14a9a73ffb3741fad8409cec51c257b8c525b4637d36f600b17fb8bb6d60691",
         intel: "ed4b093d28ce89e2967e7c9290aacdda9f90b329891c82c572de5e2d82dd51af"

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
