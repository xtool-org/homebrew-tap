cask "xtool" do
  version "1.25.1"
  sha256 "0aa1d08ee2aee34b0df47ae2fe24df4e162bf547f7699c0fb25bfb4c49a372c5"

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
