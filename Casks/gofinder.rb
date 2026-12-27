cask "gofinder" do
  arch arm: "arm64", intel: "amd64"

  version "0.18.27"
  sha256 arm:   "b6cfc253db9f32eaa6228d6dd301cd597f011909d80e541465784d02dfbf9a15",
         intel: "5bd3a9597be4bb4cd543497f913cf294752de98c5c1ea877cda4c5bafd9b8666"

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
