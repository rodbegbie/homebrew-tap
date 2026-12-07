cask "dolce" do
  version "0.5.0"
  sha256 "b72f472582fd4e63ae956b36de47b3f97bb2db72c53cf2c634d44e148aa75dea"

  url "https://cf-bucket.begbie.com/dolce/Dolce-v#{version}.dmg"
  name "Dolce"
  desc "Shows how long you have been talking on video calls"
  homepage "https://dolce.begbie.com/"

  livecheck do
    url "https://cf-bucket.begbie.com/dolce/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Dolce.app"

  zap trash: [
    "~/Library/Application Scripts/com.begbie.dolce",
    "~/Library/Containers/com.begbie.dolce",
  ]
end
