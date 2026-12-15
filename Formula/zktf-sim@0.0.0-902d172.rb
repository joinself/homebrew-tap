class ZktfSimAT000902d172 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-902d172"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-902d172.tar.gz"
    sha256 "6bed03dd16c6c9f7a3f84894aaae2f5215d4c830709afbfac07304a6c03d733d"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-902d172.tar.gz"
    sha256 "7fe4ca1b2239a3f6ad25cafa81b03298f88da2db7aa60c316d6da56855090b66"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-902d172.tar.gz"
    sha256 "ad3b33e7b4edafd4231ee79c5f51aca19303a68c210d44bb02d144fab5855f61"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
