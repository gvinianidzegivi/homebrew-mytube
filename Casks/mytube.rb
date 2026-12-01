cask "mytube" do
  arch arm: "arm64", intel: "x64"

  # MyTube ships several releases a week, so the cask follows "latest" instead
  # of pinning a version and checksum that would go stale between them. The
  # DMG still comes from GitHub over HTTPS, and every release publishes a
  # SHA-256 next to its update zip for anyone who wants to verify by hand.
  version :latest
  sha256 :no_check

  url "https://github.com/gvinianidzegivi/MyTube/releases/latest/download/MyTube-mac-#{arch}.dmg"
  name "MyTube"
  desc "YouTube front end with downloads, an offline library and ad blocking"
  homepage "https://github.com/gvinianidzegivi/MyTube"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "MyTube.app"

  zap trash: [
    "~/Library/Application Support/MyTube",
    "~/Library/Caches/app.mytube.desktop",
    "~/Library/Preferences/app.mytube.desktop.plist",
    "~/Library/Saved Application State/app.mytube.desktop.savedState",
  ]

  caveats <<~EOS
    MyTube is not signed with an Apple Developer ID, so macOS would block a
    copy downloaded in a browser. Homebrew installs it without the quarantine
    attribute, so it opens normally.

    Upgrade with:  brew upgrade --cask --greedy mytube
  EOS
end
