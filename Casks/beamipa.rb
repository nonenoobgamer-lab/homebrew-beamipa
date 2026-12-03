cask "beamipa" do
  version "1.15"
  sha256 "f1a4ae712291d2f8c5df7b5092c967865be1b8bde625c06d72bf02384f8a9cf9"

  url "https://github.com/nonenoobgamer-lab/BeamIPA/releases/download/v#{version}/BeamIPA-#{version}.dmg"
  name "BeamIPA"
  desc "Native macOS app for wireless Apple TV, iPhone, and iPad IPA sideloading"
  homepage "https://beamipa.app/"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "BeamIPA.app"

  zap trash: [
    "~/Library/Application Support/AirSign",
    "~/Library/Preferences/io.airsign.AirSign.plist",
  ]
end
