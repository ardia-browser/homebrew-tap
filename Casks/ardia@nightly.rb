cask "ardia@nightly" do
  arch intel: "-x86_64"

  version "0.2.53-nightly.3"
  sha256 arm:   "a3ec1a23c19781104d5cd36cad76b31b5bd7b11078901573cd8a00a296ac98c7",
         intel: "3fb34278298e664e34b2fc9da972aa8508816a8ab9b6bcf54b3322f66db08874"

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
