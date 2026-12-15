class ZktfSimAT0230rc126 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.126"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.126.tar.gz"
    sha256 "8c8ec5a032debe21b097c9c50ddfa319bd8d75f82989752802b116aab20e4ec1"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.126.tar.gz"
    sha256 "c02aae4ddef9493b9e2aff0e01e71e1498cb09e8f9f185e3b245d356f0114746"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.126.tar.gz"
    sha256 "ff807dc045c41c3e8673da927a75ded1f96c5a9865ea051260cf6f3511bcfded"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
