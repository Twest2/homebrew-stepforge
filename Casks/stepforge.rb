cask "stepforge" do
  arch arm: "arm64", intel: "x64"

  version "1.8.2"
  sha256 arm:   "e67aab631193b1e97165d9d8e558dc175371a7e694c127bfd045ac23879d5df5",
         intel: "42c9cf846975cd0b69eef9450dc5489e84f6ef2fa1a684af63c68f2782bccd0b"

  url "https://github.com/Twest2/StepForge/releases/download/v1.8.2/StepForge-#{version}-mac-#{arch}.dmg",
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
