class ZktfSimAT00015c641e < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-15c641e"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-15c641e.tar.gz"
    sha256 "9864822f9b0cdf2764202bfeb6d6be5db887c8eb82181ac183505dbb73f63cb0"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-15c641e.tar.gz"
    sha256 "349015e9eaa9a18d098baa8805fc8fb3c08ee9c49653a8d050e72de40f61cfc9"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-15c641e.tar.gz"
    sha256 "8b483882f255f3e0a5ef748c3bad9b5c0b4a6ca562fb77a5b963d93a72ba4029"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
