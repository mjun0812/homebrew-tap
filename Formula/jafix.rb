class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.9/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "51456803fdbfae96cef62eab7bc7989df910b29f33fe9db7327dd76adc429640"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.9/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c4544e9b0722a3dc2b02fa9c0d48e261b5c2a17a6731e7879be269cd9ea65e83"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.9/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f295b3718684cc025b0c10827dc05ef444915d9fe70d4e0e03b3a502deb9be04"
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
