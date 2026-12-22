class ZktfSimAT0230rc137 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.137"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.137.tar.gz"
    sha256 "f4665cf0ff9f1ebaba3e51ad6e42ef9a17f1e1f1ff4ef519790b4f215d3a62e4"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.137.tar.gz"
    sha256 "a34056fdf7ba6887291de981ec26411cc1cd69e1d57fd42fe38f162d9bb2bdd4"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.137.tar.gz"
    sha256 "e12fee3a1432402111c94c65f7d7a30af003829cf71bcb7c73ee42679df4d3ae"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
