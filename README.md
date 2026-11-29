# StepForge for macOS

The [Homebrew](https://brew.sh) tap for [StepForge](https://github.com/Twest2/StepForge), a free app that records step-by-step guides with screenshots.

```
brew install --cask twest2/stepforge/stepforge
```

Update with `brew upgrade --cask stepforge`. Remove with `brew uninstall --cask stepforge`; your guides stay in `~/StepForge`.

The first time you record, macOS asks to let StepForge use **Screen Recording** and **Accessibility**. Turn both on in System Settings > Privacy & Security, then start recording again.

StepForge is signed with its own certificate, not notarized by Apple, so the cask removes the download quarantine for you. If you download the disk image from GitHub yourself, allow it once in System Settings > Privacy & Security.

The cask in `Casks/stepforge.rb` is updated automatically by StepForge's release workflow.
