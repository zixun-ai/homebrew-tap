class Dew < Formula
  desc "Local-first, zero-telemetry macOS CLI that checks every app and dev tool for updates"
  homepage "https://github.com/zixun-ai/dew"
  version "0.1.4"
  license "GPL-3.0-only"

  depends_on :macos

  on_arm do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.4/dew_0.1.4_darwin_arm64.tar.gz"
    sha256 "eea1dd7a033fde8078bdbc4efa92714e3fa0baf9c9b9c9270455ee4817e6f72e"
  end

  on_intel do
    url "https://github.com/zixun-ai/dew/releases/download/v0.1.4/dew_0.1.4_darwin_amd64.tar.gz"
    sha256 "a633dc6905a45a6c5a37932ed125f058bc1468e13d3362060a56820915623bdf"
  end

  def install
    bin.install "dew"
  end

  test do
    assert_match "dew #{version}", shell_output("#{bin}/dew version")
    assert_match "\"schema_version\"", shell_output("#{bin}/dew check --json --no-cache")
  end
end
