class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.0/rclip-aarch64-apple-darwin.tar.gz"
  sha256 "ed464ef691fca56b305f79a92e8144ac05f83310063b7c3cc6891289e7d01ef0"
  license "MIT"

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
