class Blockswap < Formula
  desc "Flip between versions of your React UI, live (dev tool and AI-guide installer)"
  homepage "https://github.com/Frataque/blockswap"
  url "https://registry.npmjs.org/blockswap/-/blockswap-0.1.0.tgz"
  sha256 "75237bb25f51c589937ac700871aa0b482d518810e6b9d240bb8f680868f8fa2"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blockswap --version")
    (testpath/"CLAUDE.md").write("# Project\n")
    system bin/"blockswap", "init"
    assert_match "Versions with blockswap", (testpath/"CLAUDE.md").read
  end
end
