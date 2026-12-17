class ZktfSimAT0230rc134 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.134"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.134.tar.gz"
    sha256 "4d796172e79776948b6f6493a49b8ac25d7ad9dca647f235d21500f1101264be"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.134.tar.gz"
    sha256 "9e8408d44381110d28a006a780ab35038585368d2875e76b728f725ecfc0c361"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.134.tar.gz"
    sha256 "45869b20167c3b5a812ea00618bf093c10479f7fe0285162f5799ac378b215fa"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
