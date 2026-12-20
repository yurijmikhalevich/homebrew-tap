class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.1/rclip-aarch64-apple-darwin.tar.gz"
  sha256 "e053590cc1d47e0b638a23f3b37850408f7951884e20f06312e4aeea7e9ed514"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.1/rclip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19640dc8e1ba2a76f2402ebb00bc8a3a645458255c7076feb54c35cd5488e0df"
    end

    on_arm do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.1/rclip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01f23e9f41fb2f8aededfcb117c545a1138ae56ecf5779097877142db083df97"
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
