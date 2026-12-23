cask "ardia@nightly" do
  arch intel: "-x86_64"

  version "0.2.53-nightly.9"
  sha256 arm:   "7adac572de7ef076c71bc5e35e51fecce72a1fbe00180fc1ebe6aacb1d33bfdb",
         intel: "bfa683e5d28ceaebbe6768b6f292f7d2069b603e1f63f43e1029beed0e022e43"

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
