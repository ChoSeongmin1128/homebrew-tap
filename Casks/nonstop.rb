cask "nonstop" do
  version "0.1.4"
  sha256 "1c23bef4fadf3657b6f9c390e24af96ea8595d6a08d08b18a80fe2e9319a9465"

  url "https://github.com/ChoSeongmin1128/nonstop/releases/download/v#{version}/Nonstop-#{version}.dmg"
  name "Nonstop"
  desc "Menu bar app that keeps the system awake, even with the lid closed"
  homepage "https://github.com/ChoSeongmin1128/nonstop"

  livecheck do
    url "https://choseongmin1128.github.io/nonstop/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Nonstop.app"
  binary "#{appdir}/Nonstop.app/Contents/MacOS/nonstopctl"

  uninstall quit: "com.seongmin.Nonstop"

  zap launchctl: "com.seongmin.Nonstop.Helper",
      delete:    "/Library/Application Support/Nonstop",
      trash:     [
        "~/Library/Application Support/Nonstop",
        "~/Library/Caches/com.seongmin.Nonstop",
        "~/Library/HTTPStorages/com.seongmin.Nonstop",
        "~/Library/Preferences/com.seongmin.Nonstop.plist",
      ]
end
