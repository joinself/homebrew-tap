class ZktfSimAT0008be9753 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-8be9753"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-8be9753.tar.gz"
    sha256 "fca17dd848f43b23b41cf4b10a9fe52117164c49f661976eebe84d8d10ee7666"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-8be9753.tar.gz"
    sha256 "8d277fa6a5c2b3d9929b106d72bc1256686e511e5285d9898a21632987d8c22c"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-8be9753.tar.gz"
    sha256 "c664197ce3ad0ce7da4ffd1e3773d109d7dd6f9b1b8724fe3f01967a6c830108"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
