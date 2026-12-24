cask "kiro-meter" do
  version "1.0.1"
  sha256 "e0009050ff8ba3ae95ee8f8149296075306711fd9d81e5be43a7e4bf8b356ebd"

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
