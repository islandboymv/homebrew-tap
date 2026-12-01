cask "devtop" do
  version "0.5.5"
  sha256 "09ae730573643557e68963975b64200e086ee4da011785789aac729b9928a662"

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
