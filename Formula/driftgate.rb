class Driftgate < Formula
  desc "DriftGate CLI for canonical V4 session and execution workflows"
  homepage "https://docs.driftgate.ai"
  url "https://github.com/driftgate/driftgate-cli/releases/download/v0.1.0/driftgate-cli-0.1.0.tgz"
  sha256 "70a93b9b0b0e9b3f1b675e931ba6561beb7d627b740cc1152257e7321cd1613d"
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
