class ZktfSimAT000c2a74ac < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-c2a74ac"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-c2a74ac.tar.gz"
    sha256 "b23988f4eabfc69ccfd5cd9deeccf82c75baa31de79c66b5fd0ef3e53d43c934"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-c2a74ac.tar.gz"
    sha256 "8b83f3e3a3fccd2904b36bd6bb0fe7a003f67ddf7a1ffc61874dd926988a64d4"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-c2a74ac.tar.gz"
    sha256 "fa0d7384249f1b263aa0bdd0b9de700364fd2243ae9ab1be7072c26f20a00393"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
