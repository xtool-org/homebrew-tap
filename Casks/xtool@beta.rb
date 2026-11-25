cask "xtool@beta" do
  version "2.0.0-beta.2"
  sha256 "93e780e4b4f96ba6d48b365bdfe9ae501f111f5dbb751a0d34b9e1317f5428db"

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
