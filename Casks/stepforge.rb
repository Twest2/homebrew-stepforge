cask "stepforge" do
  arch arm: "arm64", intel: "x64"

  version "1.8.4"
  sha256 arm:   "94e94924143bb174c9770898f0e4a1173a6c1ad27ffa8d81f8c938a547e4344f",
         intel: "1e19e141c774c787d27bd5493e8701067d32b3eeb2b43fcd9329746a387a8e33"

  url "https://github.com/Twest2/StepForge/releases/download/v1.8.4/StepForge.v#{version}.mac-#{arch}.dmg",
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
