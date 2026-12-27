cask "astra-music" do
  version "0.8.0-beta"
  sha256 "4bd5fde672d317aa5a46299f5dbaece495615653ae8549076298f8c9a7d2f050"

  url "https://github.com/Boof2015/astra/releases/download/v#{version}/Astra-#{version}-Mac-arm64.dmg"
  name "Astra"
  desc "Music player with gapless playback, parametric EQ, and real-time DSP visualizers"
  homepage "https://github.com/Boof2015/astra"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta)?)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Astra.app"

  uninstall quit: "com.astra.musicplayer"

  zap trash: [
    "~/Library/Application Support/astra",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.astra.musicplayer.sfl*",
    "~/Library/Application Support/CrashReporter/Astra_*.plist",
    "~/Library/Caches/com.astra.musicplayer",
    "~/Library/Logs/Astra",
    "~/Library/Logs/DiagnosticReports/Astra-*.ips",
    "~/Library/Preferences/com.astra.musicplayer.plist",
    "~/Library/Saved Application State/com.astra.musicplayer.savedState",
  ]
end
