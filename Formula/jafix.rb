class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.7/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "384d5e3887559dd337a322ed76fcd921337955254c5cad4b9c742f66de9e8dfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.7/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "225298e2c72da73d274f263128c59b858f2a9c26f7897167a935bb36b009a415"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.7/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dbdbb7ff6b7976ef646999eb5a8be5a62d2f2fbf77e37dfb31ff37b80c0a8060"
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
