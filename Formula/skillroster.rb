class Skillroster < Formula
  desc "Local skill governance for AI agents"
  homepage "https://github.com/tt-a1i/skillroster"
  url "https://github.com/tt-a1i/skillroster/archive/refs/tags/v1.10.0.tar.gz"
  sha256 "21e906288b0646ccd9781ba2539ab6566869c5601654bda1e1541a97cdde8175"
  license "Apache-2.0"
  head "https://github.com/tt-a1i/skillroster.git", branch: "main"

  bottle do
    root_url "https://github.com/tt-a1i/homebrew-skillroster/releases/download/skillroster-1.10.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "7d31b1311f3997ef84011220ccd73b83f07bf6b8c6ebb519b2c0b8a9d8068afe"
    sha256 cellar: :any,                 x86_64_linux: "c1f8208e7377802cdf8a3271a6b2d44727362c21fb28237d85819bcfe34f4bde"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_equal "skillroster #{version}", shell_output("#{bin}/skillroster --version").strip

    output = shell_output(
      "#{bin}/skillroster scan --summary --json " \
      "--home #{testpath}/home --state-dir #{testpath}/state",
    )
    assert_match '"ok":true', output
    assert_match '"files_changed":false', output
  end
end
