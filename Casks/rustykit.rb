cask "rustykit" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "076a2c03d1abd79fe5e96dde552b0a03afadfe72199ff9b232173539fe2a99f4",
         intel: "37456b0fa9f1b54b5f036bf48eaeae14569ce15adf246189721ac812d81280e7"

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
