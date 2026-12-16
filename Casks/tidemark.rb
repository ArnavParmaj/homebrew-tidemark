cask "tidemark" do
  version "0.1.0"
  sha256 "8f7dd254daa02b8bb35b5f0a483d27c4194cc0a04cb85413d5d9a2137ed40652"

  url "https://github.com/ArnavParmaj/tidemark/releases/download/v#{version}/Tidemark-#{version}.dmg"
  name "Tidemark"
  desc "See what is filling your disk and clean it up safely"
  homepage "https://github.com/ArnavParmaj/tidemark"

  livecheck do
    url "https://github.com/ArnavParmaj/tidemark/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Tidemark.app"

  zap trash: [
    "~/Library/Application Support/Tidemark",
    "~/Library/Caches/io.github.arnavparmaj.tidemark",
    "~/Library/HTTPStorages/io.github.arnavparmaj.tidemark",
    "~/Library/Preferences/io.github.arnavparmaj.tidemark.plist",
  ]
end
