class ZktfSimAT0230rc131 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.131"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.131.tar.gz"
    sha256 "cf7643410a8ca3b83ac0cb6893dcfa45484da0b07b12809fe0756d5f1c135059"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.131.tar.gz"
    sha256 "140eabc8fab46d85c20884e95f582f81302e2f52135bfbb0f4e0eb911ec7e39a"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.131.tar.gz"
    sha256 "d194aa108c7d7af6249e2d70e93c10ab5065e479f166009e7e93698817581d63"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
