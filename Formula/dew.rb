class Dew < Formula
  desc "Local-first, zero-telemetry macOS CLI that checks every app and dev tool for updates"
  homepage "https://github.com/zixun-ai/dew"
  version "0.1.6"
  license "GPL-3.0-only"

  depends_on :macos

  on_arm do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.6/dew_0.1.6_darwin_arm64.tar.gz"
    sha256 "6500bb92d3a07cfe262e70ba55610d1908ee104ec86162d06a2075df77ab9be4"
  end

  on_intel do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.6/dew_0.1.6_darwin_amd64.tar.gz"
    sha256 "481fc755c5e128212a222477d854fb0d8bdd52109b9cfe885165bf122d912677"
  end

  def install
    bin.install "dew"
  end

  test do
    assert_match "dew #{version}", shell_output("#{bin}/dew version")
    assert_match "\"schema_version\"", shell_output("#{bin}/dew check --json --no-cache")
  end
end
