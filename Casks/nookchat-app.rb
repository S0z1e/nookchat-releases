# frozen_string_literal: true

# Written by scripts/brew-cask.sh on every release; edit that instead.
cask "nookchat-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "2b6ec68b6316031129eeab21aa6572fa96aaf383e4b9cee1208f6666e662c592",
         intel: "dbae2f1ec28dec6aa3a87e5c37c443c15c0588f962b345737ff7fa3d750f9102"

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
