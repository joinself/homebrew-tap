class ZktfSimAT000c48db58 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-c48db58"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-c48db58.tar.gz"
    sha256 "64ed2068c8568aa43f836121d8a0de30d194730d04d767251734fa4dad15b05c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-c48db58.tar.gz"
    sha256 "e19a9e2ab7e332a2252ee2a42d020aa851f5e6730faf704a8398035853e0043a"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-c48db58.tar.gz"
    sha256 "62a493efda71c29f281df4b5f399942dd2168bb193fa343f77c83b31607628c3"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
