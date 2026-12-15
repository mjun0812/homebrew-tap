class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.10/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "812213c96d9677e8c63bdde5c18a6597f9d28c22c7e26873831e48cd8f7d53df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.10/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7bbce29f2297e027d7a422c4ee3c0e4567841decacf082a26bf90f715fcd209f"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.10/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "86fc104dcaa5a6a99986fb5fbad7e39347246a2a03c0252e9fe2bc8931245ee6"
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
