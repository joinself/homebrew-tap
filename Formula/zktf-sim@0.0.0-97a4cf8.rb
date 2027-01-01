class ZktfSimAT00097a4cf8 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-97a4cf8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-97a4cf8.tar.gz"
    sha256 "fcc594c6014612ab3d47e58c55d440185947f1495a2846b997390e15e9e118b7"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-97a4cf8.tar.gz"
    sha256 "e5ae9da7e71c14fb3b5eeab1469656607e40ddc5595edc387b221733b3846857"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-97a4cf8.tar.gz"
    sha256 "c90d608c0fafda198ac1f7a2a902ce7e6013c001a747b607ef7855c539c1e01e"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
