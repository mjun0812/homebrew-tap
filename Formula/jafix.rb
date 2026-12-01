class Jafix < Formula
  desc "Fast Japanese prose linter and fixer"
  homepage "https://github.com/mjun0812/jafix"
  version "0.0.6"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v#{version}/jafix-aarch64-apple-darwin.tar.gz"
      sha256 "3d61295d32955cc68f61c3f4eada9ac5dc297c04a5e862dc5c3ad3bc97cf3469"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjun0812/jafix/releases/download/v#{version}/jafix-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc5a7a82bf050f582afcb4ca0bf82cb3cd4dafe9d93705c9a290188fa930ef14"
    end

    on_intel do
      url "https://github.com/mjun0812/jafix/releases/download/v#{version}/jafix-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e619e01839cf3168d1eebc71e5f4818c325a86a4cf00987f46734cab5d1a358"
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
