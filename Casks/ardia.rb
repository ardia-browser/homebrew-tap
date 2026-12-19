cask "ardia" do
  arch intel: "-x86_64"

  version "0.2.52"
  sha256 arm:   "d7cdbc6797c0b29f57406b3b006c14f4c48f1dafc3118bbc06c468a1e8f9345c",
         intel: "f6de599ebcd5491dc85e54f9674df25deb01d8cc1a89b5b1756f7384d2c9645d"

  url "https://github.com/ardia-browser/ardia/releases/download/v#{version}/Ardia-#{version}#{arch}.dmg"
  name "Ardia"
  desc "Web browser with Arc's sidebar and Dia's polish"
  homepage "https://ardia.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "ardia@nightly"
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
