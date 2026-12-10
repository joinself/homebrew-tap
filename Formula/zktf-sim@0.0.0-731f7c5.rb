class ZktfSimAT000731f7c5 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-731f7c5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-731f7c5.tar.gz"
    sha256 "bb37bd7d1b954b8dab905ee92589397f44f24b297bd291405c7ccfc336dbd43e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-731f7c5.tar.gz"
    sha256 "844bb975b465e3f8a29b74b0441c48729eabf9fbbe386e41aff0cd2395ef9200"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-731f7c5.tar.gz"
    sha256 "d6f79a363f90bf8cc0a1005ed5f2c3a9f69c7bfaeeba1d507d451ff1a3d1bb26"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
