class DevtopCli < Formula
  desc "See what is on a port, stop it, and find dev servers by project (Devtop's CLI)"
  homepage "https://devtop.islandboy.xyz/"
  url "https://github.com/islandboymv/devtop/releases/download/v1.0.2/devtop-cli-1.0.2.tar.gz"
  sha256 "dbb06a7f9a6f930e30c4d611c70e554c853a595a8fdaa62cbaffdf528da7f73b"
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
