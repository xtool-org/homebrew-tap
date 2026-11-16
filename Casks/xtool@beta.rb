cask "xtool@beta" do
  version "2.0.0-beta.1"
  sha256 "b8789e599abb43b42fe93529cbc90c9e3dd19f48bd600c7dad07f7f6a3a4aa6b"

  url "https://github.com/xtool-org/xtool/releases/download/#{version}/xtool.app.zip"
  name "xtool"
  desc "Cross-platform Xcode replacement"
  homepage "https://github.com/xtool-org/xtool"

  conflicts_with cask: "xtool"
  depends_on macos: :monterey

  app "xtool.app"
  binary "#{appdir}/xtool.app/Contents/Resources/bin/xtool"

  zap trash: [
    "~/.config/xtool/",
  ]
end
