cask "gofinder" do
  arch arm: "arm64", intel: "amd64"

  version "0.18.26"
  sha256 arm:   "46ce91665e64cdc7920642f05ae1f50b4303f7182ee75ac334cf07025645a1d0",
         intel: "0e57142d10b52bd17308916a52ebf041b20be7e09436048b3f5e92c257a2bab9"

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
