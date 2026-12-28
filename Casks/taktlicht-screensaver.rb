cask "taktlicht-screensaver" do
  version "0.0.3"
  sha256 "0126770a12a6d2f7b40430333f3ae25e26f5e741e9b8c4cb77453d291c47a78c"

  url "https://github.com/waschmittel/taktlicht/releases/download/v#{version}/Taktlicht-macos-appex-arm64-#{version}.app.zip"
  name "Taktlicht (App + Screen Saver)"
  desc "Minimalist OLED-first real-time music visualizer and macOS Screen Saver"
  homepage "https://github.com/waschmittel/taktlicht"

  conflicts_with cask: "taktlicht"
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Taktlicht.app"

  # The app and embedded .appex are ad-hoc signed, so macOS would refuse a quarantined copy.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Taktlicht.app"]
  end

  zap trash: [
    "~/Library/Application Support/taktlicht",
    "~/Library/Containers/dev.taktlicht.app.saver",
    "~/Library/LaunchAgents/dev.taktlicht.audio-bridge.plist",
    "~/Library/Preferences/dev.taktlicht.app.plist",
  ]

  caveats <<~EOS
    Open Taktlicht.app once to register the Screen Saver extension and grant
    System Audio Recording permission:
      open -a Taktlicht

    Then select Taktlicht in System Settings > Screen Saver (or Wallpaper > Screen Saver).
    After an upgrade, run:
      killall WallpaperAgent

    To visualize live system audio inside the sandboxed Screen Saver, run the audio bridge:
      /Applications/Taktlicht.app/Contents/MacOS/taktlicht --audio-bridge
  EOS
end
