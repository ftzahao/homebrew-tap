cask "brewdesk" do
  version "1.0.7"
  sha256 "971b3bc15850a9e0f82dca0cdb448d1dd768f99c0f1db6229b55828ad48deaf1"

  url "https://github.com/ftzahao/BrewDesk/releases/download/#{version}/BrewDesk.dmg",
      verified: "github.com/ftzahao/BrewDesk/"
  name "BrewDesk"
  desc "Native macOS GUI client for managing Homebrew"
  homepage "https://github.com/ftzahao/BrewDesk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "BrewDesk.app"

  zap trash: [
    "~/Library/Application Support/BrewDesk",
    "~/Library/Containers/com.ftzahao.BrewDesk",
    "~/Library/Caches/com.ftzahao.BrewDesk",
    "~/Library/HTTPStorages/com.ftzahao.BrewDesk",
    "~/Library/Preferences/com.ftzahao.BrewDesk.plist",
    "~/Library/Application Support/BrewDesk",
  ]

  caveats <<~EOS
    BrewDesk requires Homebrew to be installed:
      https://brew.sh

    Official requirement is macOS 26.5 or later (Apple Silicon).
  EOS
end