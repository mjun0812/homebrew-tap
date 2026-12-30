class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.3.0/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "712b3a9e556e4f1b84dcf3301c5a53a6d5ca516ac0da831a08e396cbc47fc288"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.3.0/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b0611ef950667bff32de6b0d8bc19cf176452c224745f661601ce7b8691b396"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v0.3.0/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fc845283bb7eb95a558b3b8e648f9ee04e58b32b1bd7bc487dddea530f010594"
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
