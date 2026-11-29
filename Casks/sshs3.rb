# Homebrew cask for sshs3, published to the tap repository alun-hub/homebrew-sshs3 (Casks/sshs3.rb) by the
# "Update Homebrew tap" job in .github/workflows/release.yml, which fills in 0.98.7 and 38fce2b41e872839834aa8b6995af9d4b60fe352c9b031eff3aa7e07ea598576.
cask "sshs3" do
  version "0.98.7"
  sha256 "38fce2b41e872839834aa8b6995af9d4b60fe352c9b031eff3aa7e07ea598576"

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
  # Electron 45 needs macOS 12 or later.
  depends_on macos: ">= :monterey"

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
