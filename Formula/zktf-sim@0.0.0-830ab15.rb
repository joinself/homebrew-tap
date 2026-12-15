class ZktfSimAT000830ab15 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-830ab15"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-830ab15.tar.gz"
    sha256 "67363b29e935f1c3d6dd8e2ea198bbea435d2932938436dd62577dc02dea322a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-830ab15.tar.gz"
    sha256 "cec23f5ca530c39e6096c0a5d0e700967edff95e3cf73aa1108c23a6a242cffa"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-830ab15.tar.gz"
    sha256 "c9b3bb94de76fce43afee8a680448986737b50893e97ee13e062bba4e0e7aa97"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
