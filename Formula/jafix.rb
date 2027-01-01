class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.4.0/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "2870c6148704206deaea6bc0cc56700b13b9004db97ab7ce49feb6ccd640432b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.4.0/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91e329529bef13920133e05dff717285f4fb74e9a5af5052526d2dc67e2cdd67"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v0.4.0/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e31ffc7da58a9528a508f4bbc7af849cc0db820d0f0c01af278736089718e92c"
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
