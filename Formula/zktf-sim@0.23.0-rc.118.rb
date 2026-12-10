class ZktfSimAT0230rc118 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.118"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.118.tar.gz"
    sha256 "35030a6385db3427c54b737ea33a98e61f908b29a5c169182be5c10da787b199"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.118.tar.gz"
    sha256 "130b6cf93ac44580d16ef975afca7df149c3a85b6ef9c7dbaff6fa507b412d93"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.118.tar.gz"
    sha256 "ab713274ca1e6e1f5a6ecb2a8030bb013654420dcf0c9e7e8ccadf0207055b07"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
