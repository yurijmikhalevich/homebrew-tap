class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.2/rclip-aarch64-apple-darwin.tar.gz"
  sha256 "7c71a3c9f2e37e976cd88cfd589a24a1fc99ea5aba31498c0385905ed5492983"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.2/rclip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "314c98d7cced359f2871765d0ae7634d4e3c0bc44058f8c67c203d09c7bd822d"
    end

    on_arm do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.2/rclip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3de0e62df13e077644f77cde191b558ae55c9df21606e7446de685660f1a14bf"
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
