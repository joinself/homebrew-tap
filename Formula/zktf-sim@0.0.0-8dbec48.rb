class ZktfSimAT0008dbec48 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-8dbec48"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-8dbec48.tar.gz"
    sha256 "90a5e1ae421a055fa1f29716c505bb7b9445d8f86554fadab8d295318ce7eaa1"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-8dbec48.tar.gz"
    sha256 "3b1ebf40aa04a526839c29259a554c2f245067e72b6468669526856365a542e2"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-8dbec48.tar.gz"
    sha256 "997551d65ea20e5a7e063a922a4c95c21890fde7aff1b689f744d23106e09103"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
