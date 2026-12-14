class ZktfSimAT000ae443d3 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-ae443d3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-ae443d3.tar.gz"
    sha256 "325a2c5770ad9e62831ae673a4bd0f41fc1799a396319794fb1e05651c140ac2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-ae443d3.tar.gz"
    sha256 "c4ab9c5ab3986720b29b538b109b3b056627d9a56ec478222e76a9c5cd81b8bc"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-ae443d3.tar.gz"
    sha256 "5776d0de7fed1f2d56715322fb1aa6f698225245dc23ddde2c5593859be40031"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
