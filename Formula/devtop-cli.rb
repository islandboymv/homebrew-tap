class DevtopCli < Formula
  desc "See what is on a port, stop it, and find dev servers by project (Devtop's CLI)"
  homepage "https://devtop.islandboy.xyz/"
  url "https://github.com/islandboymv/devtop/releases/download/v1.0.3/devtop-cli-1.0.3.tar.gz"
  sha256 "bd9a17fa3a859c02a7304693ee8223c3df17011c15a34b513c203c5c212ecd0d"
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
