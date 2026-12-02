cask "beamipa" do
  version "1.13"
  sha256 "6731ad86ad45c1d45684c33f26aa7fb9fdda73ce8f11e26644c03bde06bad69a"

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
