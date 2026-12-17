class ZktfSimAT0230rc133 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.133"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.133.tar.gz"
    sha256 "e92cd1b7315bf7c1510468465998ee2eb8385c3890166d97ea8c242130051424"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.133.tar.gz"
    sha256 "d4a089ea539a6bddb03a17a69c96fa4dc587f0d1a6e3ba138a1c33c8f371239e"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.133.tar.gz"
    sha256 "d3994d6d132b15e538d89f8b43882c468880440fd6659d280ae68900ba038b1e"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
