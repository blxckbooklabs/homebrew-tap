require "language/node"

class Jexxxus < Formula
  desc "Native CLI agent and BLXCKCHAT control plane for the JEXXXUS Ecosystem"
  homepage "https://github.com/blxckbooklabs/jexxx.us-cli"
  url "https://registry.npmjs.org/@jexxxus/cli/-/cli-1.6.1.tgz"
  sha256 "08090b8f805206b47d6080a67ff53f2043596cdbbd1cb9653fd993001c297cc8"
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
