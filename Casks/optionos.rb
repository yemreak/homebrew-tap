cask "optionos" do
  version "0.10.19,85386"
  sha256 "1583e0a22ef4691441d3339c426d05482c7f6fda2d09458fa0d5213e0805186a"

  url "https://api.optionos.app/v1/release/#{version.csv.second}.tar.xz"
  name "OptionOS"
  desc "Your agent works. You stay in flow"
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
