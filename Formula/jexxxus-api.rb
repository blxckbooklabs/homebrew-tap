class JexxxusApi < Formula
  desc "Authenticated vault gateway and public Bible/TTS API for the JEXXXUS Ecosystem"
  homepage "https://github.com/blxckbooklabs/jexxx.us-api"
  head "https://github.com/blxckbooklabs/jexxx.us-api.git", branch: "main"
  license "ISC"

  depends_on "node"
  depends_on "pnpm"

  def install
    libexec.install Dir["*"]
    cd libexec do
      system "pnpm", "install", "--frozen-lockfile", "--ignore-scripts"
      cd "packages/jexxxus-api" do
        system "npx", "tsc"
      end
      # Remove dev-only rollup native binaries that trigger Homebrew Mach-O HeaderPadError
      Dir.glob("node_modules/.pnpm/@rollup*").each { |p| rm_r(p) }
    end

    (bin/"jexxxus-api").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/packages/jexxxus-api/dist/index.js" "$@"
    EOS
  end

  def caveats
    <<~EOS
      To run JEXXXUS | API locally, configure your environment variables
      (see #{libexec}/packages/jexxxus-api/.env.example) and run:
        jexxxus-api
    EOS
  end

  test do
    assert_predicate bin/"jexxxus-api", :executable?
  end
end
