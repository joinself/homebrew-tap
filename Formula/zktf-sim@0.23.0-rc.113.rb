class ZktfSimAT0230rc113 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.113"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.113.tar.gz"
    sha256 "7b8944d79f5f0dc6df94362feb80d3017b663e5b4b303970ec7ee36451995ac9"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.113.tar.gz"
    sha256 "ccbcf1bc2686ba996078bb7900c515c2a01ae93f80214444ca5a2f922f6b217b"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.113.tar.gz"
    sha256 "71b5259dc7dc92c188e8e0540cae10493da66d4c072949f18658256665a6cee7"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
