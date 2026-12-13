class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.0/rclip-aarch64-apple-darwin.tar.gz"
  sha256 "c39378ab3c58b359a43f2b162e2da7cac485a8cb32e54b9978d870284815287d"
  license "MIT"

  bottle do
    root_url "https://github.com/yurijmikhalevich/homebrew-tap/releases/download/rclip-5.0.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "92d67230e6edc5872ba5ed202c1a1e5d846d36ac1b5b6530c1167279e41e085f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a8823959ada5de4189b79b3ffb0891dad94dcb8e1cd2070dfcb9653eac84a9e1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "62ddfa86d644bfcf3922197a09b5f95d4624f18bf7946d762caca767278824c6"
  end

  on_macos do
    depends_on arch: :arm64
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
