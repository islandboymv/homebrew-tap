class DevtopCli < Formula
  desc "See what is on a port, stop it, and find dev servers by project (Devtop's CLI)"
  homepage "https://devtop.islandboy.xyz/"
  url "https://github.com/islandboymv/devtop/releases/download/v0.5.7/devtop-cli-0.5.7.tar.gz"
  sha256 "407f226b2ff4e410c5453d9166dd8ca2cf14b8eea36e39cc1f49ece889d1a2aa"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :sonoma

  def install
    bin.install "devtop"
  end

  def caveats
    <<~EOS
      The Devtop app (brew install --cask islandboymv/tap/devtop) already includes this
      command, so you only need one of the two.
    EOS
  end

  test do
    assert_match "devtop who <port>", shell_output("#{bin}/devtop help")
  end
end
