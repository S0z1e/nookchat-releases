# frozen_string_literal: true

# Written by scripts/brew-cask.sh on every release; edit that instead.
cask "nookchat-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.4.0"
  sha256 arm:   "31b0a46139ef127d4ba594838574b6738e5cd009f60712617e61b1162510a1da",
         intel: "dc5835df3d3a160a20b849a9242d963ddaef6a22d27074cb4ea89a76cebd4c20"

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
