class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.2/rclip-aarch64-apple-darwin.tar.gz"
  sha256 "ad33d85e7458e1b5a74dfd64126f63db7a4f204ac697f1f43a24e1d3c89ad099"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.2/rclip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10e7bc80884c51c33905b9a9394ec063279181b7b241b72e61d023d84f316806"
    end

    on_arm do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.2/rclip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "108bf84ae1a147054608ccf82ede2b519e2b00163315d13c5506db8a340f8a03"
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
