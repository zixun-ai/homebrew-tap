class Dew < Formula
  desc "Local-first, zero-telemetry macOS CLI that checks every app and dev tool for updates"
  homepage "https://github.com/zixun-ai/dew"
  version "0.1.5"
  license "GPL-3.0-only"

  depends_on :macos

  on_arm do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.5/dew_0.1.5_darwin_arm64.tar.gz"
    sha256 "c6f5c054fc9cf83f5dfd66e1967a3073458eeb4fea19396e804fc5901c6b7d1b"
  end

  on_intel do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.5/dew_0.1.5_darwin_amd64.tar.gz"
    sha256 "20f274e6410a0aa3959589d000592724250e8dfb6c9f060c999a777c8b5bd61c"
  end

  def install
    bin.install "dew"
  end

  test do
    assert_match "dew #{version}", shell_output("#{bin}/dew version")
    assert_match "\"schema_version\"", shell_output("#{bin}/dew check --json --no-cache")
  end
end
