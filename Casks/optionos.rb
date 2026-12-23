cask "optionos" do
  version "0.10.17,80197"
  sha256 "45937e974fab66f30c949a9e5cbe823a40c26e406bc3ae7013756a7b9c6f8e25"

  url "https://api.optionos.app/v1/release/#{version.csv.second}.zip"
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
