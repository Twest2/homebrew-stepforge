cask "stepforge" do
  arch arm: "arm64", intel: "x64"

  version "1.8.3"
  sha256 arm:   "d9db40d241e1d21418e05ea9f62619a43a2b058a6ebb1a669b9eb006209d9b63",
         intel: "527d0f039700b218112c4594eb7c639fc99d59535d339044689fe013fb8b534d"

  url "https://github.com/Twest2/StepForge/releases/download/v1.8.3/StepForge-#{version}-mac-#{arch}.dmg",
      verified: "github.com/Twest2/StepForge/"
  name "StepForge"
  desc "Record step-by-step guides with screenshots"
  homepage "https://stepforge.dev/"

  depends_on macos: :monterey

  app "StepForge.app"

  # StepForge isn't notarized by Apple, so macOS would refuse to open the download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/StepForge.app"],
        writable_paths: ["StepForge.app"],
        writable_base:  :appdir
  end

  # Guides stay in ~/StepForge.
  zap trash: [
    "~/Library/Application Support/StepForge",
    "~/Library/Preferences/com.stepforge.app.plist",
    "~/Library/Saved Application State/com.stepforge.app.savedState",
  ]

  caveats <<~EOS
    The first time you record, macOS asks to let StepForge use Screen Recording
    and Accessibility. Turn both on in System Settings > Privacy & Security.
  EOS
end
