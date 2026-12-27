cask "bookmarkbridge" do
  version "0.9.0"
  sha256 "07a28391f4aaadd767d502e1f98956a81ea2117fa8878afdb2f9b8eb32df36ec"

  url "https://github.com/mjun0812/BookmarkBridge/releases/download/v#{version}/BookmarkBridge.zip"
  name "BookmarkBridge"
  desc "Two-way bookmark sync between Safari and Google Chrome"
  homepage "https://github.com/mjun0812/BookmarkBridge"

  depends_on macos: :sonoma

  app "BookmarkBridge/BookmarkBridge.app"
  artifact "BookmarkBridge/ChromeExtension", target: "#{HOMEBREW_PREFIX}/share/bookmarkbridge/ChromeExtension"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/BookmarkBridge.app"]
    run "/usr/bin/codesign",
        args: ["--force", "--deep", "--options", "runtime", "-s", "-", "{{appdir}}/BookmarkBridge.app"]
  end

  uninstall quit:  "com.mjun0812.BookmarkBridge",
            rmdir: "#{HOMEBREW_PREFIX}/share/bookmarkbridge"

  zap trash: [
    "~/Library/Application Support/BookmarkBridge",
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/com.mjun0812.bookmarkbridge.json",
    "~/Library/Preferences/com.mjun0812.BookmarkBridge.plist",
  ]

  caveats <<~EOS
    BookmarkBridge is ad-hoc signed and not notarized by Apple.
    After every install or upgrade, allow Full Disk Access for BookmarkBridge again.
    Load or reload the Chrome extension from:
      #{HOMEBREW_PREFIX}/share/bookmarkbridge/ChromeExtension
  EOS
end
