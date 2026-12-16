class ZktfSimAT000138ecee < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-138ecee"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-138ecee.tar.gz"
    sha256 "c4526cc4d21168203c77fc55b4158464c3f807e3dcecfc2702bdc96dbc0cc3f4"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-138ecee.tar.gz"
    sha256 "b27472030dcdb691127993a7e20989ba87159ffd491284be6695fe75e4da1aaf"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-138ecee.tar.gz"
    sha256 "ac1347c82e0773756b6e2f11498e99d0a29dc9d7a786d7cd8f1271400ab22f5a"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
