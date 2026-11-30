cask "stepforge" do
  arch arm: "arm64", intel: "x64"

  version "1.8.0"
  sha256 arm:   "b87ad3546e7980dd80563d8a72016ba8987020b64c98d713f31e45148e1ec838",
         intel: "ccbc1e55e76589f9145e145a6852ee4b2019832e80466e0d6d3ce2107f2c0625"

  url "https://github.com/Twest2/StepForge/releases/download/v1.8.0/StepForge-#{version}-mac-#{arch}.dmg",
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
