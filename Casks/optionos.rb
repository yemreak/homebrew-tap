cask "optionos" do
  version "0.10.3,46153"
  sha256 "eb08c532903d4116b2ddc7f7364d6914494f00fe07e8cc8d08ab30f342958cc1"

  url "https://api.optionos.app/v1/release/#{version.csv.second}.zip"
  name "OptionOS"
  desc "Show AI what you mean. Stay in your flow"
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
