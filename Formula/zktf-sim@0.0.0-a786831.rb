class ZktfSimAT000a786831 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-a786831"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-a786831.tar.gz"
    sha256 "21bf89110a70193862bab2749681b97b2cb1fef1ba1fea24cf780724f1e75b96"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-a786831.tar.gz"
    sha256 "3b6df5f8480472f4c16b33b0e0e48e34fcf3c17c6d4171e09aaff108d868263c"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-a786831.tar.gz"
    sha256 "4d3a933e101660a2c27cda12d53b50c28cb213db6e0caf205a2ce89681490396"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
