cask "tridog" do
  version "0.10.2"
  sha256 "faa8c1dd57b2818fc4f7e50aa60041f2c87dfcff4d08b635782fa7b86486b7f6"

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
    TriDog 使用自签名证书，未经 Apple 公证。首次打开若被拦截，请到
    “系统设置 → 隐私与安全性”点击“仍要打开”。
    之后还需在“隐私与安全性 → 辅助功能”中允许 TriDog。
  EOS
end
