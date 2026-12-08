cask "optionos" do
  version "0.10.5,50157"
  sha256 "abab50d28e75609c7e4908fba9f98b2daed8ead08ea4a25b6b9009048c2f8787"

  url "https://api.optionos.app/v1/release/#{version.csv.second}.zip"
  name "OptionOS"
  desc "Stay in flow. Your agent gets it the first time"
  homepage "https://optionos.app/"

  livecheck do
    url "https://api.optionos.app/v1/appcast"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "OptionOS.app"

  uninstall quit: "app.optionos"
end
