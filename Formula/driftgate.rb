class Driftgate < Formula
  desc "DriftGate CLI for canonical V4 session and execution workflows"
  homepage "https://docs.driftgate.ai"
  url "https://github.com/driftgate/driftgate-cli/releases/download/v0.1.0/driftgate-cli-0.1.0.tgz"
  sha256 "e7885e607521d67b2723fe178503b3d3242a72ebe993e476c7d67586118a9d72"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", "-g", cached_download, "--prefix", prefix
    bin.install_symlink Dir["#{prefix}/bin/driftgate"].first => "driftgate"
  end

  test do
    assert_match "driftgate", shell_output("#{bin}/driftgate --help")
  end
end
