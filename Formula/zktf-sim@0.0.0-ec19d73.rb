class ZktfSimAT000ec19d73 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-ec19d73"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-ec19d73.tar.gz"
    sha256 "c54c9947c862edcae377f8d7cccea6c6eb032b290c3f212326fc9976667d4dfc"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-ec19d73.tar.gz"
    sha256 "a145d3c3d5ef0240d8a36463b2a6db636afbe5c9b90d52d93b293b589697f56c"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-ec19d73.tar.gz"
    sha256 "40a458f0f177d0d8ec34aed6076bce63adc958420ca8420528e321347e163183"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
