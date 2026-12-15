class ZktfSimAT000bbf25cc < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-bbf25cc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-bbf25cc.tar.gz"
    sha256 "06081bb51bb7e9ae7e10e6ef9b110db9475591e1a86cbbce93a11475f52febf2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-bbf25cc.tar.gz"
    sha256 "13a1b4378248aefaafc13db9932469478d84b768c00dea030f663af22925036d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-bbf25cc.tar.gz"
    sha256 "a86ede97712d4dc8fe0b4586eb2be6e09877f8b8c8d23ac152a1681c3c50af4d"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
