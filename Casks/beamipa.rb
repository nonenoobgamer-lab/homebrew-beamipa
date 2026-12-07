cask "beamipa" do
  version "1.21"
  sha256 "0a4d641671a15d654e68e08466cb79e7eed4539b3d9512b5d4a376178a042d0c"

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
