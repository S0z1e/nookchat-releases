# frozen_string_literal: true

# Written by scripts/brew-cask.sh on every release; edit that instead.
cask "nookchat-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "80c7a18957e247f0f794f348a75687de078152c40758b6d9803fade4c6f2cbf2",
         intel: "62a8fcf476dcc33e12bb5c1cec4e08195531bc0e6a5f5c6807b011a0d44bac17"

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
