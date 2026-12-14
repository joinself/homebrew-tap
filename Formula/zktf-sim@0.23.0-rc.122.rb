class ZktfSimAT0230rc122 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.122"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.122.tar.gz"
    sha256 "d46cb35143227bcf513257789a32295d223d08aa943d839ec13bede238742969"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.122.tar.gz"
    sha256 "19e4e43b2a5c514a982c135e18800a6055c9544769e9aae9a63133c68d945989"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.122.tar.gz"
    sha256 "8bdbeaba1c2de1c026d590916c7fdbfb3f4d4dac5cf9c5d9e7da381b94673002"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
