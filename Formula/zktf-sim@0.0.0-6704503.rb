class ZktfSimAT0006704503 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-6704503"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-6704503.tar.gz"
    sha256 "e5996e8c826d3fa4a168a6a1dde123376ce0f8fde107607ad589cdf327f447c5"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-6704503.tar.gz"
    sha256 "3ff3918bd88494d0e1a81694e1f4c3d6143261aa2c65a041e417df07d7189604"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-6704503.tar.gz"
    sha256 "957da3dde5cbf11d6b10e52bc039d852b76765d6db7f67d3e219e53b0aacff3d"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
