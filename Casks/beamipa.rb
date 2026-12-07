cask "beamipa" do
  version "1.22"
  sha256 "bb1cc43b024f9fbe57c8456c6a84a1cb6ca06bb8919f345ca5c505753b87c52d"

  url "https://github.com/nonenoobgamer-lab/BeamIPA/releases/download/v#{version}/BeamIPA-#{version}.dmg"
  name "BeamIPA"
  desc "Native macOS app for wireless Apple TV, iPhone, and iPad IPA sideloading"
  homepage "https://beamipa.app/"

  depends_on macos: ">= :sequoia"

  app "BeamIPA.app"

  zap trash: [
    "~/Library/Application Support/AirSign",
    "~/Library/Preferences/io.airsign.AirSign.plist",
  ]
end
