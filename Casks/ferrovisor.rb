cask "ferrovisor" do
  version "1.0.0"
  sha256 "130fedf049bef710be5312a45d2c511434090e87cca81c938880246d00bba825"

  url "https://github.com/Louis-06/ferrovisor/releases/download/v#{version}/Ferrovisor-#{version}-arm64.dmg"
  name "Ferrovisor"
  desc "Run Windows 11 ARM and Linux virtual machines"
  homepage "https://github.com/Louis-06/ferrovisor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ferrovisor.app"
  binary "#{appdir}/Ferrovisor.app/Contents/MacOS/fvctl"

  # No `zap` stanza on purpose: the app's data folder contains the virtual machines.

  caveats <<~EOS
    Ferrovisor is not notarized by Apple, so macOS blocks the first launch.
    If you trust this copy, open System Settings > Privacy & Security and
    click "Open Anyway". This can come back after an upgrade.

    Before an upgrade, shut down your virtual machines and quit Ferrovisor.
    If you use bridged or host-only networks, reinstall the network helper
    from the Networks window afterwards.

    Uninstalling keeps your virtual machines, in:
      ~/Library/Application Support/Ferrovisor
  EOS
end
