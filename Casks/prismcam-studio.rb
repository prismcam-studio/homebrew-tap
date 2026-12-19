cask "prismcam-studio" do
  arch arm: "arm64"

  version "1.0.1"
  sha256 "0c06be8ad560f6a2b4b9941720aa68cb46d2e5dc6d05f40849b948296ad0207e"

  url "https://github.com/prismcam-studio/prismcam-studio/releases/download/v#{version}/PrismCamStudio-#{version}-#{arch}.dmg"
  name "PrismCam Studio"
  desc "Free, open-source, Apple Silicon-native virtual camera and live production studio"
  homepage "https://prismcam-studio.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PrismCam Studio.app"

  caveats <<~EOS
    To activate the system-wide macOS Virtual Camera Extension:
      1. Open PrismCam Studio -> Output tab -> click "Install Virtual Camera"
      2. Enable PrismCam Studio in System Settings -> General -> Login Items & Extensions -> Camera Extensions
      3. Quit (Cmd+Q) and reopen Zoom, Chrome, Teams, Safari, or FaceTime once.
  EOS

  zap trash: [
    "~/Library/Application Support/PrismCam Studio",
    "~/Library/Preferences/dev.aimickyj.prismcam.plist",
  ]
end
