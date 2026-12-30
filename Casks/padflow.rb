cask "padflow" do
  version "1.0.0"
  sha256 "3d8584899b2b1d97a22376e5cb9c1cd31ca1620d5d15296cde1397153676af7c"

  url "https://github.com/rajadityaaa23/PadFlow/releases/download/v#{version}/PadFlow-#{version}-arm64.dmg"
  name "PadFlow"
  desc "Local macOS menu bar utility that turns trackpad edges into controls"
  homepage "https://github.com/rajadityaaa23/PadFlow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "PadFlow.app"

  zap trash: [
    "~/Library/Preferences/local.padflow.plist",
  ]

  caveats <<~EOS
    PadFlow uses a local self-signed certificate rather than a paid Apple Developer ID.
    On first launch, approve it in System Settings -> Privacy & Security -> Open Anyway,
    or clear the quarantine attribute manually:
      xattr -dr com.apple.quarantine /Applications/PadFlow.app
  EOS
end
