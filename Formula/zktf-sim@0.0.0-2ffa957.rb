class ZktfSimAT0002ffa957 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-2ffa957"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-2ffa957.tar.gz"
    sha256 "6857dc8fe729505c512ab0bd3b7acfca5b8cf4709071fbbb35c43267881231f5"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-2ffa957.tar.gz"
    sha256 "f819f03d4be5d437382a0a2a0ffe9390e37c801222def19f68a4843537781670"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-2ffa957.tar.gz"
    sha256 "1e73c93b02558c4be81918e777653c586d31fd496ce47263823d7148ff1c2aac"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
