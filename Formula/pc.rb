class Pc < Formula
  desc "Terminal matchup matrix for Pokemon Champions and VGC planning"
  homepage "https://github.com/Mario-SO/pokemon-champions-matrix"
  url "https://github.com/Mario-SO/pokemon-champions-matrix/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "621d37171038c1a1ed027cbd7ca77148cd07303738ca6d8a2c7d2ccfb2e8a3aa"
  license "MIT"
  head "https://github.com/Mario-SO/pokemon-champions-matrix.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "matchup matrix", shell_output("#{bin}/pc --help")
  end
end
