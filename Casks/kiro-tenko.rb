cask "kiro-tenko" do
  version "1.0.0"
  sha256 "cdc26f5c5fe7e084e50c62a26765cf136a86c42b335bb2bae06addded617f8fa"

  url "https://github.com/kairyu/kiro-tenko/releases/download/v#{version}/KiroTenko-v#{version}.zip"
  name "Kiro Tenko"
  desc "Roll call overlay for Kiro IDE windows (unofficial)"
  homepage "https://github.com/kairyu/kiro-tenko"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself with Sparkle, so brew upgrade leaves a self-updated copy
  # alone (brew upgrade --greedy always reinstalls).
  auto_updates true
  depends_on macos: :sonoma

  app "Kiro Tenko.app"

  uninstall quit: "me.kairyu.tenko"

  zap trash: [
    "~/Library/Application Support/me.kairyu.tenko",
    "~/Library/Caches/me.kairyu.tenko",
    "~/Library/HTTPStorages/me.kairyu.tenko",
    "~/Library/Preferences/me.kairyu.tenko.plist",
  ]

  caveats <<~EOS
    Kiro Tenko needs Accessibility permission to see the key combo and read Kiro
    window titles. macOS asks on first launch.

    It also needs its Kiro extension in every Kiro window. Choose
    "Install Kiro Extension" in the menu-bar ghost's menu, then reload each
    Kiro window (Developer: Reload Window).
  EOS
end
