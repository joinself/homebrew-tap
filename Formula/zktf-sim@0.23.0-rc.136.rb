class ZktfSimAT0230rc136 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.136"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.136.tar.gz"
    sha256 "a8307c6cfb8cdc9a0b9ba7a12e33e709319d9f30223fed01a8ee4bab448ee0cf"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.136.tar.gz"
    sha256 "415fa12ccb368ece2d79fe5bbb524e143274d9dac217d4466da995d351e0fd8d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.136.tar.gz"
    sha256 "999375f9e2bee9cf418eb24c74e592f41737872a17741bdbfd0434096dc2a23f"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
