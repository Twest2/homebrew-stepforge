cask "stepforge" do
  arch arm: "arm64", intel: "x64"

  version "1.8.6"
  sha256 arm:   "5e9c27ae8524cd4bb6a56491b4fa5bee9ddf2ee3a1b1fa2c09f1bef522ec1c9c",
         intel: "2119eebee1632cf22cf1295e82878d19d98562cbc9291408163955760aadeecf"

  url "https://github.com/Twest2/StepForge/releases/download/v1.8.6/StepForge.v#{version}.mac-#{arch}.dmg",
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
