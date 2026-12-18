class ZktfSimAT000d640502 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-d640502"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-d640502.tar.gz"
    sha256 "a77c5ed1108829485df074ac6c9bb7d77855d304b73b5d6643cc08dae7ad2cfd"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-d640502.tar.gz"
    sha256 "7ace405f986d960aa68cd9abcd6dfbe8bf8854a8d31e7e8d4789324ad48828b9"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-d640502.tar.gz"
    sha256 "64b67031e5115528a14dc83a06eef1ba37a683b8a7ad2e827707e162ade99d41"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
