class ZktfSimAT0230rc121 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.121"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.121.tar.gz"
    sha256 "2b17ad3360bccca3b5e622d7c6e26bbf27c780e77f5a23c1013714e360f93a46"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.121.tar.gz"
    sha256 "1faefca4e3f52c7bd2ff6e6b464c961dbe4abe8b655a2982a9ff986d120da47e"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.121.tar.gz"
    sha256 "6b5bcd07cb4030af9fe5603c1ea424108f7a3188e6cbedf21b0daece15ef76c5"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
