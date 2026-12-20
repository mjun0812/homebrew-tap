class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.2.0/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "93f7170dd91dd20ae6d8b75162433341f7d41ef4949ed6db534cba24043db124"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.2.0/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac7596c56bae6e908d4047ede085a784b840bcb393749c26c6118eca35a02be6"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v0.2.0/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41e45f47bfce36b4b40adf5642f96d366c59ef3bed00b7ed1a3d6207740368e6"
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
