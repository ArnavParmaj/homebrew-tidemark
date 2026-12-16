# Homebrew tap for Tidemark

[Tidemark](https://github.com/ArnavParmaj/tidemark) is a free, open-source Mac app that shows what is filling your disk and cleans it up safely.

```bash
brew tap arnavparmaj/tidemark
brew trust --tap arnavparmaj/tidemark
brew install --cask tidemark
```

Tidemark is signed with the project's own certificate, not notarized by Apple, so the first launch needs one **Open Anyway** click in System Settings → Privacy & Security. See the [install guide](https://github.com/ArnavParmaj/tidemark#installing).

The app updates itself (Sparkle); `brew upgrade` is only needed if you turn that off.
