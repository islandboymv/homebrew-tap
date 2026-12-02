cask "devtop" do
  version "0.5.6"
  sha256 "a0ad0e794a07037a6958aaee38f22fc08fc5f227bf40761fe86dd4b370f36c3f"

  url "https://github.com/islandboymv/devtop/releases/download/v#{version}/Devtop-#{version}.dmg"
  name "Devtop"
  desc "Process, port and dev server monitor for developers"
  homepage "https://devtop.islandboy.xyz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Devtop.app"
  binary "#{appdir}/Devtop.app/Contents/Helpers/devtop"

  zap trash: [
    "~/Library/Application Support/Devtop",
    "~/Library/Caches/io.github.islandboymv.devtop",
    "~/Library/HTTPStorages/io.github.islandboymv.devtop",
    "~/Library/Logs/Devtop",
    "~/Library/Preferences/io.github.islandboymv.devtop.plist",
  ]

  caveats <<~EOS
    Devtop isn't notarised by Apple yet. The first time you open it, macOS will stop it:
    click Done, then System Settings › Privacy & Security › Open Anyway.
    Devtop updates itself after that.
  EOS
end
