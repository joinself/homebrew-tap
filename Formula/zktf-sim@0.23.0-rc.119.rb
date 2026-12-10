class ZktfSimAT0230rc119 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.119"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.119.tar.gz"
    sha256 "372308e3d32dbdba68da251072101061b547b5cd89104eeacc14d1045b782b11"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.119.tar.gz"
    sha256 "4e4b31de2ae0be7d139eeb1b552cfdafbe16d3e339ffc3cbf251442e5671fffa"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.119.tar.gz"
    sha256 "af3c5593e87ea135d8ace8d83bcfe11e79da87df09ab7cb9e1df29ff7ee3f9ba"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
