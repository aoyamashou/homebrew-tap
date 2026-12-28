cask "tridog" do
  version "1.1"
  sha256 "b0b6f599ec77dcb6a845db62809c861aea314695bf78a900061e9cde04c97f89"

  url "https://github.com/aoyamashou/TriDog/releases/download/v#{version}/TriDog-#{version}.zip"
  name "TriDog"
  name "三语狗输入快切"
  desc "Switch between three input methods with the Command keys"
  homepage "https://github.com/aoyamashou/TriDog"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TriDog.app"

  uninstall quit: "io.github.aoyamashou.tridog"

  zap trash: [
    "~/Library/Logs/TriDog.log",
    "~/Library/Preferences/io.github.aoyamashou.tridog.plist",
  ]

  caveats <<~EOS
    TriDog 已使用 Developer ID 签名并通过 Apple 公证，可直接打开。
    首次安装或升级到 1.0 后，需在“隐私与安全性 → 辅助功能”中允许 TriDog。
  EOS
end
