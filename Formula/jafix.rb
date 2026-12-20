class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.1.0/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "4a74c1ba1e1b51df738914e6748f5f806c0ce2e6a785eeec6a0fb62ddec14849"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.1.0/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d7225d7dc7d89684ea2a43ecbd79b644ec6d1b30be1bdf669dbd1abcd92e2ff5"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v0.1.0/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3e94453066c37689b156fa01b72afb4c082bc2b148f6c132b3e49f2ef0ee9ba4"
    end
  end

  def install
    bin.install "jafix"
    doc.install "CRATE_LICENSES.txt", "LICENSE-APACHE", "LICENSE-MIT", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_equal "jafix #{version}\n", shell_output("#{bin}/jafix --version")
    ENV["XDG_CONFIG_HOME"] = testpath.to_s
    sample = testpath/"sample.md"
    sample.write("これは（確認）です。\n")
    system bin/"jafix", "fix", sample
    assert_equal "これは(確認)です。\n", sample.read
  end
end
