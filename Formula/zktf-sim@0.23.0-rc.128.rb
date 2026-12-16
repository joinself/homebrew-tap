class ZktfSimAT0230rc128 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.128"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.128.tar.gz"
    sha256 "3d8d3792e8845cf6c1a32f4546cba2ce8a040511ca3085e8b28363034eb72ecc"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.128.tar.gz"
    sha256 "819cbe3644c98d1bca5b4e53ad7f5407a5fed56d08ec99e5c01801e761bdb476"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.128.tar.gz"
    sha256 "37ae733fb154889a935d7d8a2c8c3de8324ef83a336d2fcfc856ce4757b8bf62"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
