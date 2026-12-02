require "language/node"

class Jexxxus < Formula
  desc "Native CLI agent and BLXCKCHAT control plane for the JEXXXUS Ecosystem"
  homepage "https://github.com/blxckbooklabs/jexxx.us-cli"
  url "https://registry.npmjs.org/@jexxxus/cli/-/cli-1.3.1.tgz"
  sha256 "130d2da808c15e1b7d14528e9bc4afb3d5978f151e7f46914b23f7d8b4e2e8dc"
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
