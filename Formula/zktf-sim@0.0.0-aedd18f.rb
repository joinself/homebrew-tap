class ZktfSimAT000aedd18f < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-aedd18f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-aedd18f.tar.gz"
    sha256 "b43ad7d022fd115f6fd1e3346e67e25b194bea4b3214d222386ab432fff7be3f"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-aedd18f.tar.gz"
    sha256 "ae0863854e9cf88600a5a408ab9149824568e5d786474cf17444a06f92ea7d2a"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-aedd18f.tar.gz"
    sha256 "a370b9342f76aad776eacec6997fac0178d4892a36e68d4ebc0dba635af9de54"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
