class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.8/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "fce23a859766679eae441cd4bb661fdc9091eefde24f4d9bdcb28704f7154fdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.8/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e87e5d4e49e9028649c50a4e9fcc046c109978fdccdb8fefc7fee15289660e7a"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v0.0.8/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a6d1be51fad2b164250e3d31ea39e4163338f677ed25521682424f012bccd1b"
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
