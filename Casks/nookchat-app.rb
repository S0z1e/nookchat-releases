# frozen_string_literal: true

# Written by scripts/brew-cask.sh on every release; edit that instead.
cask "nookchat-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.0"
  sha256 arm:   "ed9dc2737ad2582b7a2bab3382c048792affb4ee375963cff0d0652ed1def22d",
         intel: "ee2761372ff0d57c784c97a8cf1787205daa826aa90298807075266f1cddefea"

  url "https://github.com/S0z1e/nookchat-releases/releases/download/v#{version}/nookchat-#{version}-#{arch}.dmg"
  name "NookChat"
  desc "Native desktop AI workspace"
  homepage "https://github.com/S0z1e/nookchat-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "NookChat.app"

  zap trash: "~/.nookchat"

  caveats <<~EOS
    NookChat builds are currently ad-hoc signed. If macOS Gatekeeper blocks
    opening the app, run:
      xattr -cr /Applications/NookChat.app
  EOS
end
