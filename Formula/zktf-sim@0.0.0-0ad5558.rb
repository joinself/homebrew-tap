class ZktfSimAT0000ad5558 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-0ad5558"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-0ad5558.tar.gz"
    sha256 "1a18f0468421014477ff3dcf54f2b01a7a4fbb8b511cb74a57a9b691f36eea16"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-0ad5558.tar.gz"
    sha256 "4a84ade9fa306d07c5ea65c78f95efdc03c489cb479b8a5b9149118f069c43c1"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-0ad5558.tar.gz"
    sha256 "80637c7df7601a8ee2123cacb600836793b1635d8453f6ec16e5a2225d80e4b0"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
