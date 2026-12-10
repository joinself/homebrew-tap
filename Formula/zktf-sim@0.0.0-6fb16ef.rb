class ZktfSimAT0006fb16ef < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-6fb16ef"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-6fb16ef.tar.gz"
    sha256 "ace94d24f24fd7a21a6d18d1a0474e28409529b294858c6bc6324c1bbee4aadc"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-6fb16ef.tar.gz"
    sha256 "d5ea6293be67c38ceaba16c7ad9b34f913223c501787df075e92c75fa0566231"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-6fb16ef.tar.gz"
    sha256 "66a2ea0bc4b0fafc606392b84e951e92ed4e23ca217c555c10d8ef51df280d33"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
