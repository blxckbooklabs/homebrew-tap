require "language/node"

class Jexxxus < Formula
  desc "Native CLI agent and BLXCKCHAT control plane for the JEXXXUS Ecosystem"
  homepage "https://github.com/blxckbooklabs/jexxx.us-cli"
  url "https://registry.npmjs.org/@jexxxus/cli/-/cli-1.3.2.tgz"
  sha256 "2975225f0f42983e428b48e8ab995823fec2d4266487742b005866aed260eb60"
  license "ISC"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jexxxus --version")
  end
end
