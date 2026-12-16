class ZktfSimAT0230rc129 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.129"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.129.tar.gz"
    sha256 "90ce85968dc5820e814b2f5692cc4c60451613aaa2e59da0d8415998f2e263e2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.129.tar.gz"
    sha256 "6248ebd5ab8ca2c0a57ac483661054066a71e3db37810754c7c2f1dd15a1d018"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.129.tar.gz"
    sha256 "d462afd905eba5b55cb7dfe396bda0059622097563447ce2c6febb109169423a"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
