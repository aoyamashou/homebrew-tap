cask "tridog" do
  version "1.0"
  sha256 "14d4c046d52fd12b25e1554ae78f93ce5ce396a925439f921fdba53a09846616"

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
