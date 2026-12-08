cask "stepforge" do
  arch arm: "arm64", intel: "x64"

  version "1.8.5"
  sha256 arm:   "efa141407344afb45e5c48084a9f9eebdbe2560f0362eee65dc3e25e7bcc7598",
         intel: "11229128e6c023e62d8a27fd402cf9f231cfe7d30af7dfa424dc1e56b5e5f6e1"

  url "https://github.com/Twest2/StepForge/releases/download/v1.8.5/StepForge.v#{version}.mac-#{arch}.dmg",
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
