class ZktfSimAT00093fb50c < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-93fb50c"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-93fb50c.tar.gz"
    sha256 "031604806d124c28aae4b571b6472659d08d98520b0006bb406af78b8142e57c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-93fb50c.tar.gz"
    sha256 "b2224c1098434f65864f2d772eb4fd335e99f43fc9684840ceeec89c95b61ba3"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-93fb50c.tar.gz"
    sha256 "9f6d3b6e962e607408b6ce5d14c0fb6e1b8445679b9338c49e0885db3f7a9909"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
