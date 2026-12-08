cask "container-desktop" do
    version "0.20.0"
    sha256 "ed614365606ad1fd58b17dd1949e163e8ccb0b499d6950ff05271a345088a8f7"

    url "https://github.com/sembsa/ContainerDesktop/releases/download/v#{version}/ContainerDesktop.dmg",
        verified: "github.com/sembsa/ContainerDesktop/"
    name "Container Desktop"
    desc "Native macOS GUI for Apple's container CLI"
    homepage "https://github.com/sembsa/ContainerDesktop"

    livecheck do
      url :url
      strategy :github_latest
    end

    depends_on macos: :tahoe
    depends_on arch: :arm64
    depends_on formula: "container"

    app "ContainerGUI.app"

    zap trash: [
      "~/Library/Application Support/ContainerGUI",
      "~/Library/Caches/com.containerdesktop.ContainerGUI",
      "~/Library/HTTPStorages/com.containerdesktop.ContainerGUI",
      "~/Library/Preferences/com.containerdesktop.ContainerGUI.plist"
    ]
end