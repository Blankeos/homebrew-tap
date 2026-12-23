cask "matteframe" do
  version "0.1.1"
  sha256 "3af046c40d1a4ab41533553436661919aeb7c15451235923975abc5a54964142"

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
