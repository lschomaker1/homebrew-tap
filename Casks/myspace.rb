cask "myspace" do
  version "1.1.0"
  sha256 "37ec87386f5d8938a5d4507723ee407a5adccf634dd469ff7793f488cf31540e"

  url "https://github.com/lschomaker1/myspace/releases/download/v#{version}/myspace-#{version}-universal.zip"
  name "myspace"
  desc "Custom names for macOS Spaces and a banner when you switch desktops"
  homepage "https://github.com/lschomaker1/myspace"

  depends_on macos: :sonoma

  app "myspace.app"

  uninstall quit: "io.github.lschomaker1.myspace"

  zap trash: "~/Library/Preferences/io.github.lschomaker1.myspace.plist"
end
