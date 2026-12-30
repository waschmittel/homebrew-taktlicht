cask "taktlicht" do
  version "0.1.3"
  sha256 "bf1a2da30cb998adc093ad622a864b43e04be1c52eebdad48d621196a1a898d3"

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
