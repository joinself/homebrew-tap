class ZktfSimAT0230rc114 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.114"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.114.tar.gz"
    sha256 "059ceb69c1c98e4a63ffc38e3ca37ea1f6e1b2342778b229c1b30f711b7079a5"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.114.tar.gz"
    sha256 "5cfa6063c246cafb1b3a5a0da9e7a755f4ace10ce6fdcd6d91798c75eedc2a4f"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.114.tar.gz"
    sha256 "bc5679710d75bea21f3c300cd95cd0d6167fde25fa2f5987c83665fe12f643e1"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
