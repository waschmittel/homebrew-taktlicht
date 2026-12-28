cask "taktlicht" do
  version "0.0.3"
  sha256 "b7dcca9a75ecde6f5d7043589412069d2bc380514c176a855ad2dd07acf97ead"

  url "https://github.com/waschmittel/taktlicht/releases/download/v#{version}/Taktlicht-macos-standalone-arm64-#{version}.app.zip"
  name "Taktlicht"
  desc "Minimalist OLED-first real-time music visualizer (standalone app)"
  homepage "https://github.com/waschmittel/taktlicht"

  conflicts_with cask: "taktlicht-screensaver"
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Taktlicht.app"

  # The app is ad-hoc signed, so macOS would refuse to launch a quarantined copy.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Taktlicht.app"]
  end

  zap trash: [
    "~/Library/Application Support/taktlicht",
    "~/Library/Preferences/dev.taktlicht.app.plist",
  ]

  caveats <<~EOS
    Launch Taktlicht once and grant System Audio Recording permission when prompted
    so it can react to your Mac's audio. Press F for fullscreen, or O for settings.
  EOS
end
