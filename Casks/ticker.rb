cask "ticker" do
  version "2.2.0"
  sha256 "5e07b7eee71aa487345adb84120e001677b9eb7a3fcfe41ddf656904985766f0"

  url "https://github.com/rhsev/ticker/releases/download/v#{version}/Ticker-v#{version}.zip"
  name "Ticker"
  desc "LED dot-matrix ticker for the menu bar, controlled from the command-line"
  homepage "https://github.com/rhsev/ticker"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Ticker.app"
  binary "#{appdir}/Ticker.app/Contents/MacOS/ticker"

  uninstall quit: "com.rhsev.ticker"

  zap trash: "~/.config/ticker"

  caveats <<~EOS
    Open Ticker once to start it. To start it at login, add it under
    System Settings > General > Login Items.
  EOS
end
