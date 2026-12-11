class GofinderTui < Formula
  desc "Terminal file manager derived from goFinder"
  homepage "https://github.com/aoyamashou/goFinder-TUI"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/aoyamashou/goFinder-TUI/releases/download/v0.1.0/gf_darwin_arm64.tar.gz"
      sha256 "0ed2818467c069dec81d75b05e490f4606952e580bb302a68c312a9df42a7c5e"
    end

    on_intel do
      url "https://github.com/aoyamashou/goFinder-TUI/releases/download/v0.1.0/gf_darwin_amd64.tar.gz"
      sha256 "e5e2af29f8bc1b4acb505697acdbc55c571a96571f5b7c8571ebe52c957ce8a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aoyamashou/goFinder-TUI/releases/download/v0.1.0/gf_linux_arm64.tar.gz"
      sha256 "960fa3d81fc3aca651f428807e420e0225557fdb3c85c3987e8e251b61f1df35"
    end

    on_intel do
      url "https://github.com/aoyamashou/goFinder-TUI/releases/download/v0.1.0/gf_linux_amd64.tar.gz"
      sha256 "315385cb963045100503e0b430130328e62c5613f2ba193d4e856d61ca0f67db"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  conflicts_with "gf", because: "both install a `gf` binary"

  def install
    bin.install "gf"
  end

  test do
    assert_match "gf", shell_output("#{bin}/gf -shell-init zsh")
  end
end
