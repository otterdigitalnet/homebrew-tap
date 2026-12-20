cask "otterbeam" do
  version "1.11.609,1684"
  sha256 "e1991a5cbe4ab26e0c5e054c39faa22da0f9d64758c21b26b8298915ff65a5fd"

  url "https://beam.otterd.com/releases/macos/Otar-#{version.csv.first}+#{version.csv.second}.dmg"
  name "Otar"
  desc "Command your coding agents, terminals and computers from any device"
  homepage "https://beam.otterd.com/about"

  livecheck do
    url "https://beam.otterd.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Otar.app"

  zap trash: [
    "~/Library/Application Support/OtterBeam",
    "~/Library/Caches/com.otterd.beam",
    "~/Library/Preferences/com.otterd.beam.plist",
  ]
end
