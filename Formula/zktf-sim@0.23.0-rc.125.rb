class ZktfSimAT0230rc125 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.125"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.125.tar.gz"
    sha256 "3cc044a39776320dd3d0be6198a19dc473fbb07ababeabdc29ba1604e5857fe7"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.125.tar.gz"
    sha256 "cbcb5284cfe925a2f9a5558f311961e5bec5e6a3c2b980e1170ed0b564d240e9"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.125.tar.gz"
    sha256 "1f1c88e03519ab4dedb10f769096b754ed4fe5abda01a38a9cb2b7d617a9bd30"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
