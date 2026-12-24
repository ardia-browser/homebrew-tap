cask "ardia" do
  arch intel: "-x86_64"

  version "0.2.53"
  sha256 arm:   "69d772f13a2d9bd65282adf2100d49775019e062867654087620f7333f40b4a9",
         intel: "d0b47823c823302048cdf2b75304cc06a5579efdf47949f81fe5458119237a0e"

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
