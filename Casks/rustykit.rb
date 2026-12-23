cask "rustykit" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "a1294a823d45041f6557e0c07cfedbd9ae4d11411ea6aa95e043cad7d7221999",
         intel: "aca6ec2f2c6ec2e6eacf6b963bc8c7685d67cdfe520af3baa0ec0da08853af8c"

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
