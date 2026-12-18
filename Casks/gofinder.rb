cask "gofinder" do
  arch arm: "arm64", intel: "amd64"

  version "0.18.25"
  sha256 arm:   "60d575f3a0d6351fed9e322653212070a8be821b93e54338965acc2bfc8f0d8c",
         intel: "e8087c2b86a2456bbebc06c6cdda02fe7659f5c35771c4f9388c89250222b523"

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
