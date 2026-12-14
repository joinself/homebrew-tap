class ZktfSimAT000edcf509 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-edcf509"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-edcf509.tar.gz"
    sha256 "283010c97942eb562893458fd21e126366c4eb07240f9c9a834cab6ba0d5086c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-edcf509.tar.gz"
    sha256 "9300b6e7b73f1d5edb6ba608c1c1725fc6c95e0c8af3ee7dd22f2b9a5b9686f6"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-edcf509.tar.gz"
    sha256 "326e97221d5706317a08191076ab2619383362f475c08b0ba1d5fd44581e3fa1"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
