class ZktfSimAT0230rc135 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.135"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.135.tar.gz"
    sha256 "d9e2400b07776fcea50ae536b6793467575ce8564675cad041e1992e6eb0bdf3"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.135.tar.gz"
    sha256 "c9950aeb1f94ffbd81e7992f0d6e3ceebd8fe67460deaa41270429eda22283e5"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.135.tar.gz"
    sha256 "9cea97bdfd25322571c5a966bdc9b744447650a385f90549ab6e1cb64b2ca3b5"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
