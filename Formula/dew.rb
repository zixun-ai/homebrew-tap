class Dew < Formula
  desc "Local-first, zero-telemetry macOS CLI that checks every app and dev tool for updates"
  homepage "https://github.com/zixun-ai/dew"
  version "0.1.3"
  license "GPL-3.0-only"

  depends_on :macos

  on_arm do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.3/dew_0.1.3_darwin_arm64.tar.gz"
    sha256 "7db40ee69c652d9cb5debd736af4ab14854c7e76b10f5007c282a6c1088d7aed"
  end

  on_intel do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.3/dew_0.1.3_darwin_amd64.tar.gz"
    sha256 "ec7ef271055b7373ced7cad9c9a587eb0cd625e8f408a9c27f734cac00abbe7c"
  end

  def install
    bin.install "dew"
  end

  test do
    assert_match "dew #{version}", shell_output("#{bin}/dew version")
    assert_match "\"schema_version\"", shell_output("#{bin}/dew check --json --no-cache")
  end
end
