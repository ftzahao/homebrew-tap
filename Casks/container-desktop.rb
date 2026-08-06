cask "container-desktop" do
    version "0.3.1"
    sha256 "2f2003494cc600c533734921b4301ba1fc9a17806e89d121571e0b3c9ff9dabe"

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