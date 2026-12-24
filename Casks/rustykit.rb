cask "rustykit" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "9830c5d71e21fd0307917e63138e44dff5321f8ceb945667839452b849fcb936",
         intel: "de832ff83b02760f803d92a10b81a4236a688c65138b82dfa9bc5cdb7eff67cf"

  url "https://github.com/OmkarPujeri/rustykit/releases/download/v#{version}/rustyKit_#{version}_#{arch}.dmg"
  name "rustyKit"
  desc "547 native, offline-first developer & file utilities"
  homepage "https://github.com/OmkarPujeri/rustykit"

  depends_on macos: ">= :monterey"

  app "rustyKit.app"

  caveats <<~EOS
    Unsigned build: if macOS Gatekeeper warns on first launch, run:
      xattr -cr /Applications/rustyKit.app
  EOS
end
