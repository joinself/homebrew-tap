class ZktfSimAT00071344bc < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-71344bc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-71344bc.tar.gz"
    sha256 "bc80d3cf465973118e552b8d79affc8cd677dd4ac13df947bc00e936c4420c7b"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-71344bc.tar.gz"
    sha256 "47e1946b9d8b3eede6bfc9edc1c0c12fc01d304ba7ccc12c2779c5fc8e9e31ea"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-71344bc.tar.gz"
    sha256 "a1b12a24b41d0a421a2cac642e6e71753d47b3b04a95f4978d12bddbcfd85553"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
