cask "xtool" do
  version "1.25.0"
  sha256 "74bb94515dbca637f27d3ac47b1bde5e19b9da3a4735a9fc1d392b203c56ccf8"

  url "https://github.com/xtool-org/xtool/releases/download/#{version}/xtool.app.zip"
  name "xtool"
  desc "Cross-platform Xcode replacement"
  homepage "https://github.com/xtool-org/xtool"

  conflicts_with cask: "xtool@beta"
  depends_on macos: :monterey

  app "xtool.app"
  binary "#{appdir}/xtool.app/Contents/Resources/bin/xtool"

  zap trash: [
    "~/.config/xtool/",
  ]
end
