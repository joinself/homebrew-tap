class ZktfSimAT00001154d2 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-01154d2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-01154d2.tar.gz"
    sha256 "1d14f5eb77d36a7332c931c66be841b074a0ef21301601ab156ab8cbe249f4db"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-01154d2.tar.gz"
    sha256 "b3caa3fa65ca396e8ff66a19c7c12eb2f791e537c98d698b197b19b59e266881"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-01154d2.tar.gz"
    sha256 "ed85c365822184afd0bffdf8db96bbfb25bdc7fc02708ca74401fa8f0af630e1"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
