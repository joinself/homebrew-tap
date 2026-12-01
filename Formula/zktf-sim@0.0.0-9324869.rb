class ZktfSimAT0009324869 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-9324869"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-9324869.tar.gz"
    sha256 "bf33a6636ea801d7120c81f202f5e6561ca0a19e7f689cd1f6136a15f8b91703"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-9324869.tar.gz"
    sha256 "8102a8e637544dcb943cc7e6350b424f20d7322b784ce961f4c3b47e9fbad720"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-9324869.tar.gz"
    sha256 "2b4f4c5f638853a063e82346b9d1f8098f112b7cd7ed0f8f2e9f82e7d9688bf3"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
