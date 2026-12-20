class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.0/rclip-aarch64-apple-darwin.tar.gz"
  sha256 "ed464ef691fca56b305f79a92e8144ac05f83310063b7c3cc6891289e7d01ef0"
  license "MIT"

  bottle do
    root_url "https://github.com/yurijmikhalevich/homebrew-tap/releases/download/rclip-5.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8a808be5f1c6001d0d10b425aa0f90fcb1b1f2e08b359306b280f5a96aca3e69"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9349ef4fcb93d8063009762d23ba11f1104b2f576e0fe477bace4fd412059083"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "61bba8e19ebbba586fd870b017b7004956100a93b3791e57bac6203ecc052dcb"
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.0/rclip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4598cb9ffa40997c1f63883fe72c085c3da73d1487d1f3cdb7df3434ab9644a"
    end

    on_arm do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.0/rclip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d56804980bf1ec9749a68a9055c84dfa95216a6977ab06ca49a6756cd9fd2d9"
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
