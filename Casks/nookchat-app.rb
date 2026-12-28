# frozen_string_literal: true

# Written by scripts/brew-cask.sh on every release; edit that instead.
cask "nookchat-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.2"
  sha256 arm:   "9406171abc7972078aa872af5588fd576a5c4912940bb0ab341a0927cc52557d",
         intel: "300245bd08998e77db83c316e40c9ef84cbc579f845ac4099e7906f291811076"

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
