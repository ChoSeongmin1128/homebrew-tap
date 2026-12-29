cask "nonstop" do
  version "0.1.3"
  sha256 "bbde943128848413ec35a50743d0281394986d1ac505e57736ba18381d4bbdeb"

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
