class ZktfSimAT0003d4b97d < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-3d4b97d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-3d4b97d.tar.gz"
    sha256 "478e29dcbc92445779457e797bd8653305ab24aa01d5a1bcf6a4ab8a59babcd1"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-3d4b97d.tar.gz"
    sha256 "4ff406fe99ddf05dbad4f689de3bdfc336f5ab2f8e890a8ca505779dcdeb2cfe"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-3d4b97d.tar.gz"
    sha256 "4a15ba3d790c16eff169f35baba9c27d52843ee71fac0e6f29388945dea22bb9"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
