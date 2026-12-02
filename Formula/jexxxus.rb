require "language/node"

class Jexxxus < Formula
  desc "Native CLI agent and BLXCKCHAT control plane for the JEXXXUS Ecosystem"
  homepage "https://github.com/blxckbooklabs/jexxx.us-cli"
  url "https://registry.npmjs.org/@jexxxus/cli/-/cli-1.6.0.tgz"
  sha256 "b4e52bd1509bfbc757a86025c4fd1b4992d1ef1c29d33241aab53a573a54a568"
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
