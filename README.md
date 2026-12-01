# mjun0812/homebrew-tap

Homebrew formulae and casks for [jafix](https://github.com/mjun0812/jafix), [BookmarkBridge](https://github.com/mjun0812/BookmarkBridge), and [RobotoMonoJP](https://github.com/mjun0812/RobotoMonoJP).

```sh
brew install mjun0812/tap/jafix
brew install --cask mjun0812/tap/bookmarkbridge
brew install --cask mjun0812/tap/font-roboto-mono-jp
```

Installing by the full name lets Homebrew trust that package, so `brew upgrade` updates it afterwards.

| Package | Type | Platforms | Updated by |
| --- | --- | --- | --- |
| `jafix` | Formula | Apple Silicon Mac, Linux (x86_64, ARM64) | By hand from the release's `checksums.txt` |
| `bookmarkbridge` | Cask | macOS 14 or later | The BookmarkBridge release workflow |
| `font-roboto-mono-jp` | Cask | macOS | The RobotoMonoJP release workflow |

BookmarkBridge is ad-hoc signed and not notarized. The cask removes the quarantine attribute and signs the app again on this Mac.
