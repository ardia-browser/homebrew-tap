cask "ardia@nightly" do
  arch intel: "-x86_64"

  version "0.2.53-nightly.2"
  sha256 arm:   "e528e952425ae7aaea09d8afb8fe2ec68c8ed8c134055b5c9f107a3a3ade3b27",
         intel: "b8d1c0cdc75c4ec37ab3bbe3d593a8d2a9d4f580030ed1ad563c504a39a267b4"

  url "https://github.com/ardia-browser/ardia/releases/download/v#{version}/Ardia-#{version}#{arch}.dmg"
  name "Ardia Nightly"
  desc "Web browser with Arc's sidebar and Dia's polish"
  homepage "https://ardia.dev/nightly"

  livecheck do
    url "https://github.com/ardia-browser/ardia.git"
    regex(/^v?(\d+(?:\.\d+)+-nightly\.\d+)$/i)
  end

  auto_updates true
  conflicts_with cask: "ardia"
  depends_on macos: :sonoma

  app "Ardia.app"

  zap trash: [
    "~/Library/Application Support/Ardia",
    "~/Library/Application Support/com.ardia.browser",
    "~/Library/Caches/com.ardia.browser",
    "~/Library/HTTPStorages/com.ardia.browser",
    "~/Library/HTTPStorages/com.ardia.browser.binarycookies",
    "~/Library/Preferences/com.ardia.browser.plist",
    "~/Library/Saved Application State/com.ardia.browser.savedState",
  ]
end
