cask "gofinder" do
  arch arm: "arm64", intel: "amd64"

  version "0.18.24"
  sha256 arm:   "2fb6fc2981c6f5c0ad65c784373e35992498557c33fc3811b88e5e6e53284f39",
         intel: "2ee44f2f9b664857910754ca0917fd59239d646eda35e0a113e5978448994986"

  url "https://github.com/aoyamashou/goFinder/releases/download/v#{version}/gofinder-#{version}-#{arch}.dmg"
  name "goFinder"
  desc "Keyboard-and-mouse file manager"
  homepage "https://gofinder.ryou.im/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "goFinder.app"

  uninstall quit: "io.github.aoyamashou.gofinder"

  zap trash: [
    "~/Library/Application Support/goFinder",
    "~/Library/Caches/goFinder",
    "~/Library/Logs/goFinder",
  ]

  caveats <<~EOS
    goFinder 使用自签名证书，未经 Apple 公证。首次打开若被拦截，请到
    “系统设置 → 隐私与安全性”点击“仍要打开”。
  EOS
end
