class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  version "5.0.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.0/rclip-aarch64-apple-darwin.tar.gz"
      sha256 "c39378ab3c58b359a43f2b162e2da7cac485a8cb32e54b9978d870284815287d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.0/rclip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c877ed42c748ca2ec9bad3ca5ad2d05e539cfbf90cbb4afd7134203cf8f0c195"
    end

    on_arm do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.0/rclip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4322c9fd30d7a04c0168c7c5893da1255fd13e8f163719663bfac09bcec3080"
    end
  end

  def install
    bin.install "rclip"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "rclip #{version}", shell_output("#{bin}/rclip --version")
  end
end
