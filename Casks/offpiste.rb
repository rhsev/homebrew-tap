cask "offpiste" do
  version "1.0"
  sha256 "06bf8a9eecff2f7abe28b30ccdd13db7f5050c6df14ce633297c2af9332eebed"

  url "https://github.com/rhsev/offpiste/releases/download/v#{version}/offpiste-v#{version}.zip"
  name "offpiste"
  desc "Scrolls one window while you work in another"
  homepage "https://github.com/rhsev/offpiste"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "offpiste.app"

  uninstall quit: "com.rhsev.offpiste"

  zap trash: "~/Library/Preferences/com.rhsev.offpiste.plist"

  caveats <<~EOS
    offpiste needs macOS 27.3 or later and the Accessibility permission.
    Open it once, a window leads to the right place in System Settings.
  EOS
end
