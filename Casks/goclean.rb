cask "goclean" do
  version "1.0.0"
  sha256 "e95b5c17dd86d7dbe9de1ee24f539652dc72c9463b5944d101dab9967ad94c04"

  url "https://github.com/codzze/goclean/releases/download/v#{version}/GoClean-#{version}-macOS.zip"
  name "GoClean"
  desc "Disk analyzer, smart cleanup and app uninstaller"
  homepage "https://github.com/codzze/goclean"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "GoClean.app"

  zap trash: [
    "~/Library/Preferences/com.goclean.app.plist",
    "~/Library/Saved Application State/com.goclean.app.savedState",
  ]

  caveats <<~EOS
    GoClean is ad-hoc signed and not notarized. If macOS blocks the first launch,
    right-click GoClean in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine /Applications/GoClean.app
  EOS
end
