class ZktfSimAT0230rc124 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.124"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.124.tar.gz"
    sha256 "313ad2b7a22a47125c581cdb5173bae7eef235dfcb6cf24e90b7a22d46a4a344"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.124.tar.gz"
    sha256 "b6068030b45e92b27411bade34a0339badbb29518bd85026769818a2bdf8d85e"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.124.tar.gz"
    sha256 "a24666c40db40e722962ba68b00254fd495c44d8e3b95a02a0e7670c359710b2"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
