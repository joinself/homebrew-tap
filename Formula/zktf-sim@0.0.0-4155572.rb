class ZktfSimAT0004155572 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-4155572"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-4155572.tar.gz"
    sha256 "31c7c9c677748dacd692b231900c280cea06a14aa51978d930f5107320a45122"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-4155572.tar.gz"
    sha256 "cd319dac02131a3c6cc0e685818b5d27db321263726fd82b999ea2a347cdd547"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-4155572.tar.gz"
    sha256 "6110b8c322137e5a179c0a3ad99b139f72f02a4cd31b80ce5312ae7663f88b5b"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
