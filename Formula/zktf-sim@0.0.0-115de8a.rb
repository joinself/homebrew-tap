class ZktfSimAT000115de8a < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-115de8a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-115de8a.tar.gz"
    sha256 "4c020b8f9bbda31ebd59daf1cb09909adb8e3dc3575a103d2f80eca4cf20caab"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-115de8a.tar.gz"
    sha256 "e6f501de551979e8ae765679d701a9d1e6ae4faa2d087714ce863ce50aa7d8ac"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-115de8a.tar.gz"
    sha256 "8fe77619701e7fb04dc44ac14b7b1e91227b13680495e773d7d534058dd1dfb8"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
