class ZktfSimAT0230rc117 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.117"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.117.tar.gz"
    sha256 "36ec50a8bda449bca146d3297c96d22503492d9b35d686b7b72c86d20154fe02"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.117.tar.gz"
    sha256 "90b5c6ec3bede74336534573810f4016185516b725b6815d1f100896909bad39"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.117.tar.gz"
    sha256 "3477ae31cc42c0216a10be28ea93397b759da093c7d8e2af2d80cd98d32fa609"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
