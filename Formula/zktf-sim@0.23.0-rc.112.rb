class ZktfSimAT0230rc112 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.112"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.112.tar.gz"
    sha256 "3baf007493cc383d194d60f2f1256f337a5d14422684ceacc4ea87d2424b3da8"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.112.tar.gz"
    sha256 "123d5395513c5041ebba8dd50500f2d4e6667ab325dabf631874231002791024"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.112.tar.gz"
    sha256 "91dd918c80f6365561b10ba1b6afdff43af05a3731166f4bf4318e51d7617e13"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
