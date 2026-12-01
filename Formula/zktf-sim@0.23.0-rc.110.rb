class ZktfSimAT0230rc110 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.110"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.110.tar.gz"
    sha256 "77db690f02e8385f1bca172f6cc73588f844e617f3c282c784cbed3fb497de82"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.110.tar.gz"
    sha256 "b21a3570d64beefbd093163e0f31a9a969452b25388f02cafd5374c9d7cd062e"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.110.tar.gz"
    sha256 "b8bda82f6731e47a59454e5fcd634341b997aedb7ca0a75055feac0268d66ffc"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
