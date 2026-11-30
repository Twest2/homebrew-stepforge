cask "stepforge" do
  arch arm: "arm64", intel: "x64"

  version "1.8.1"
  sha256 arm:   "2d47c70851b2b5527a8be0aa9591af72b7d33f8779336931472946be85238852",
         intel: "913b75aac3055a7441295db3aa0ca90885d0b71f6d2ffc501a6a8c533b7b3286"

  url "https://github.com/Twest2/StepForge/releases/download/v1.8.1/StepForge-#{version}-mac-#{arch}.dmg",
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
