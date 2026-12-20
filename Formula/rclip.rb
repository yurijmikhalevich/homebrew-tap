class Rclip < Formula
  desc "Semantic photo search for the command-line"
  homepage "https://github.com/yurijmikhalevich/rclip"
  url "https://github.com/yurijmikhalevich/rclip/releases/download/v5.1.1/rclip-aarch64-apple-darwin.tar.gz"
  sha256 "e053590cc1d47e0b638a23f3b37850408f7951884e20f06312e4aeea7e9ed514"
  license "MIT"

  bottle do
    root_url "https://github.com/yurijmikhalevich/homebrew-tap/releases/download/rclip-5.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cc30267a3f17ef1b5ecad983abeba743efb861b46707ecb3526c4dd9cfa60e53"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "cdcfa1e8fd967c4705e086753ce51fe43257e637cf84b4bb682da1a70c2d3429"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "246c40ca98e1100c003e4beabdd1035bbce2468390640671ef142e4150c3034e"
  end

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
