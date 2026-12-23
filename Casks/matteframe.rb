cask "matteframe" do
  version "0.1.0"
  sha256 "cc475d0220cab2a06e9189265c96478eb6dbb1259705fefc4dc1d783fe34044a"

  url "https://github.com/Blankeos/matteframe/releases/download/v#{version}/Matteframe-aarch64-apple-darwin.zip"
  name "Matteframe"
  desc "16:9 guide for screen recording"
  homepage "https://github.com/Blankeos/matteframe"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Matteframe.app"

  uninstall quit: "ai.blankeos.matteframe"

  zap trash: "~/Library/Preferences/ai.blankeos.matteframe.plist"

  caveats <<~EOS
    Matteframe is not notarized by Apple, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
    macOS asks again after each update.
  EOS
end
