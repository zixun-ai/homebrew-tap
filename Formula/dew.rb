class Dew < Formula
  desc "Local-first, zero-telemetry macOS CLI that checks every app and dev tool for updates"
  homepage "https://github.com/zixun-ai/dew"
  version "0.1.2"
  license "GPL-3.0-only"

  depends_on :macos

  on_arm do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.2/dew_0.1.2_darwin_arm64.tar.gz"
    sha256 "e9aa323186661d0a78b8b9f06589520475e2190d91e12b21905f2c91b801e5d2"
  end

  on_intel do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.2/dew_0.1.2_darwin_amd64.tar.gz"
    sha256 "fcb6c6ecdb057b697da51d5b12784808bbc7871cf46c42f0e501b4299b20824b"
  end

  def install
    bin.install "dew"
  end

  test do
    assert_match "dew #{version}", shell_output("#{bin}/dew version")
    assert_match "\"schema_version\"", shell_output("#{bin}/dew check --json --no-cache")
  end
end
