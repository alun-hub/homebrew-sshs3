# Homebrew cask for sshs3, published to the tap repository alun-hub/homebrew-sshs3 (Casks/sshs3.rb) by the
# "Update Homebrew tap" job in .github/workflows/release.yml, which fills in 0.98.15 and d49ab8506b22da52659c2a238d6107a9ebcaa438f8710457b61bf72ce70285af.
cask "sshs3" do
  version "0.98.15"
  sha256 "d49ab8506b22da52659c2a238d6107a9ebcaa438f8710457b61bf72ce70285af"

  url "https://github.com/alun-hub/sshs3/releases/download/v#{version}/sshs3-#{version}-mac-arm64.zip"
  name "sshs3"
  desc "SSH, SFTP and Kubernetes client with smartcard support and dual-pane file management"
  homepage "https://github.com/alun-hub/sshs3"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Only Apple silicon: age-plugin-yubikey, which the app bundles, has no Intel build for macOS.
  depends_on arch: :arm64
  # Electron 45 builds the app for macOS 13 or later. Team Vault needs 14: the bundled age-plugin-yubikey is built
  # for that, but the rest of the app works on 13.
  depends_on macos: :ventura

  app "sshs3.app"

  zap trash: [
    "~/.sshs3",
    "~/Library/Application Support/sshs3",
    "~/Library/Logs/sshs3",
    "~/Library/Preferences/com.sshs3.app.plist",
    "~/Library/Saved Application State/com.sshs3.app.savedState",
  ]

  caveats <<~EOS
    sshs3 is not notarized by Apple, so macOS blocks its first start. Allow it once under
    System Settings → Privacy & Security → "Open Anyway", or remove the quarantine flag:

      xattr -dr com.apple.quarantine "#{appdir}/sshs3.app"

    sshs3 does not update itself on macOS. Update it with:

      brew upgrade --cask sshs3
  EOS
end
