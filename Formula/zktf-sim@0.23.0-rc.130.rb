class ZktfSimAT0230rc130 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.130"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.130.tar.gz"
    sha256 "32b8d671132732bf87d570b2b83b9ce6a9bddd1d9c4d4045cb18319a383f82ea"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.130.tar.gz"
    sha256 "b65c8a7c9301b5eda7cce487d4e0e657b0ba73c32b601032569210c6408b69bf"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.130.tar.gz"
    sha256 "10f5c64e4ceb6c5222e5e9e915ed08897d2dc1c5f47a648d8e1632601342e283"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
