class Dew < Formula
  desc "Local-first, zero-telemetry macOS CLI that checks every app and dev tool for updates"
  homepage "https://github.com/zixun-ai/dew"
  version "0.1.1"
  license "GPL-3.0-only"

  depends_on :macos

  on_arm do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.1/dew_0.1.1_darwin_arm64.tar.gz"
    sha256 "90c719ea2535d62f6b0b17cb03e4af4406d26e626d1c4bcff61b24f1a6af2ce8"
  end

  on_intel do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.1/dew_0.1.1_darwin_amd64.tar.gz"
    sha256 "9539d1d3548857ed228b7b0b55c933ef753494c9952b848f4af1f07efc151820"
  end

  def install
    bin.install "dew"
  end

  test do
    assert_match "dew #{version}", shell_output("#{bin}/dew version")
    assert_match "\"schema_version\"", shell_output("#{bin}/dew check --json --no-cache")
  end
end
