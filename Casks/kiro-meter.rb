cask "kiro-meter" do
  version "1.0.0"
  sha256 "5051bf608b4a9f3b13e0632f592049ecdca391c10d38fb3041b76e2cde7b2765"

  url "https://github.com/kairyu/kiro-meter/releases/download/v#{version}/KiroMeter-v#{version}.zip"
  name "Kiro Meter"
  desc "Ghost meter overlay showing what each Kiro IDE window is doing (unofficial)"
  homepage "https://github.com/kairyu/kiro-meter"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself with Sparkle, so brew upgrade leaves a self-updated copy
  # alone (brew upgrade --greedy always reinstalls).
  auto_updates true
  depends_on macos: :sonoma

  app "Kiro Meter.app"

  uninstall quit: "me.kairyu.kiro-meter"

  zap trash: [
    "~/Library/Application Support/me.kairyu.kiro-meter",
    "~/Library/Caches/me.kairyu.kiro-meter",
    "~/Library/HTTPStorages/me.kairyu.kiro-meter",
    "~/Library/Preferences/me.kairyu.kiro-meter.plist",
  ]

  caveats <<~EOS
    Kiro Meter needs Accessibility permission to see the key combo and read Kiro
    window titles. macOS asks on first launch.

    It also needs its Kiro extension in every Kiro window. It offers to install
    it on first launch (later: "Install Kiro Extension" in the menu-bar icon's
    menu); then reload each Kiro window (Developer: Reload Window).
  EOS
end
