cask "xtool@beta" do
  version "2.0.0-beta.4"
  sha256 "bdc0f67ad0bfdc76e118f2d91363ff1782db3143f459591c73fe17d7eecf7e03"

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
