cask "dolce" do
  version "0.4.2"
  sha256 "ad21e0fb594a761a06d753c6e3d83ff8d228841297470dde5737ad04e4870833"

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
