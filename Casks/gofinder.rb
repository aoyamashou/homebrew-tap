cask "gofinder" do
  arch arm: "arm64", intel: "amd64"

  version "0.18.23"
  sha256 arm:   "90f6ac18d9fe411b932fb73963131728ea49e33726b0ca82ccbb9e8b0be2cbc8",
         intel: "145206be91b55888732051c5577d5cc9a95fe295a11afa7dbf1421f3506627d8"

  url "https://github.com/aoyamashou/goFinder/releases/download/v#{version}/gofinder-#{version}-#{arch}.dmg",
      verified: "github.com/aoyamashou/goFinder/"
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
