class ZktfSimAT0230rc127 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.127"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.127.tar.gz"
    sha256 "ade95e0a0b75c5e0f1d644cc43d07f3a2981e499313cdd9d6ea6396a3a1367f3"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.127.tar.gz"
    sha256 "28cee49d88bdfee63adcab5e7d37f23085ff0a643e1cc1825a383672ac48d878"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.127.tar.gz"
    sha256 "55c32536dda32e2c72bbeaa1d4cd77d316b2143b78429661727a79c40c215762"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
