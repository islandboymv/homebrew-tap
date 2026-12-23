cask "devtop" do
  version "1.0.3"
  sha256 "0ed596c0a7d984c815eb281f7e449527368b4c5f2aa7020da9fe842307115147"

  url "https://github.com/islandboymv/devtop/releases/download/v#{version}/Devtop-#{version}.dmg"
  name "Devtop"
  desc "Run local dev projects with HTTPS domains, logs, mail and databases"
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
    After that, Devtop offers each update and installs it when you say so.
  EOS
end
