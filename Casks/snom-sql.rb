cask "snom-sql" do
  version "0.3.0"
  sha256 "95635ecb3e2418a30c3bda79d718037a878729eeec8af5488825bfcaa948dd7d"

  url "https://github.com/Blankeos/snom-sql/releases/download/v#{version}/snom-sql-aarch64-apple-darwin.zip"
  name "snom-sql"
  desc "Small, keyboard-first client for 24 databases"
  homepage "https://github.com/Blankeos/snom-sql"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "snom-sql.app"

  uninstall quit: "com.blankeos.snom-sql"

  zap trash: [
    "~/Library/Application Support/snom-sql",
    "~/Library/Preferences/com.blankeos.snom-sql.plist",
    "~/Library/Saved Application State/com.blankeos.snom-sql.savedState",
  ]

  caveats <<~EOS
    snom-sql is not notarized by Apple, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
    macOS asks again after each update.

    DuckDB files also need its library: brew install duckdb
  EOS
end
