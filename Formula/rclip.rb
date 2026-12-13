class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.1/rclip-aarch64-apple-darwin.tar.gz"
  sha256 "8ddf618df8c05ec448c9a134b49525bf063793a959172c6b520cbbb57a0f4753"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.1/rclip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3245fff0ed45fa7702cec2e437eb8951d9d705d4e5edfb75abcdaa39f8189cbe"
    end

    on_arm do
      url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.0.1/rclip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "518a667adb083235b6475a7382dfa9ca76e304ab310a25c306a45448a8ac286c"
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
