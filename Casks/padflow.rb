cask "padflow" do
  version "1.0.2"
  sha256 "71f61d5c83a8808fa9cc49d6d413240e41eecf9bbadaa1bf83f3914b96fba353"

  url "https://github.com/rajadityaaa23/PadFlow/releases/download/v#{version}/PadFlow-#{version}-arm64.dmg"
  name "PadFlow"
  desc "Local menu bar utility that turns trackpad edges into controls"
  homepage "https://github.com/rajadityaaa23/PadFlow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "PadFlow.app"

  zap trash: "~/Library/Preferences/local.padflow.plist"

  caveats <<~EOS
    PadFlow uses a local self-signed certificate rather than a paid Apple Developer ID.
    On first launch, approve it in System Settings -> Privacy & Security -> Open Anyway,
    or clear the quarantine attribute manually:
      xattr -dr com.apple.quarantine /Applications/PadFlow.app
  EOS
end
