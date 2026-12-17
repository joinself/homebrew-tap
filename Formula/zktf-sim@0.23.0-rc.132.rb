class ZktfSimAT0230rc132 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.132"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.132.tar.gz"
    sha256 "5b9f9dcd932edc264ed96b876a46a9b04139e809dfca1fd34d2429b43af3b3e0"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.132.tar.gz"
    sha256 "3e8e20575a80efa6b15fce2300061ef68b77c6103e61503b56395e0a9b6f4694"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.132.tar.gz"
    sha256 "288588838014aebcfeb2015e1520073f25a7df28c5b019b2e614de01bc7bbeaa"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
