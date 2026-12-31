cask "bookmarkbridge" do
  version "0.10.1"
  sha256 "4c00ab221ed8a67d9782209498b336ed0498c245fe764f1e046bffa33088cb75"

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
