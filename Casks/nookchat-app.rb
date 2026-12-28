# frozen_string_literal: true

# Written by scripts/brew-cask.sh on every release; edit that instead.
cask "nookchat-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.3.0"
  sha256 arm:   "c69b47c62de1704b99f7264a13e36e4548d5a8fc188a9042385790d1cdbe48e7",
         intel: "0d672381e80e41421cb532afbb9ead09dfc3fc0c9d6dd7bbfd4b4c71fb56cefa"

  url "https://github.com/S0z1e/nookchat-releases/releases/download/v#{version}/nookchat-#{version}-#{arch}.dmg"
  name "NookChat"
  desc "Native desktop AI workspace"
  homepage "https://github.com/S0z1e/nookchat-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "NookChat.app"

  zap trash: "~/.nookchat"

  caveats <<~EOS
    NookChat builds are currently ad-hoc signed. If macOS Gatekeeper blocks
    opening the app, install with --no-quarantine or run:
      xattr -cr /Applications/NookChat.app
  EOS
end
