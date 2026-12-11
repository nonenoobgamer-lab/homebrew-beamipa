cask "beamipa" do
  version "1.25"
  sha256 "5ab69043eaab0f2b9f4b69b0d0185e5afd990230ed348b6439d61499f34d741b"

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
