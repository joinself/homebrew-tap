class ZktfSimAT0230rc115 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.115"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.115.tar.gz"
    sha256 "a0ef92903d1b8fc2ea84f788da3cf2577cdee5387a21d35914f63b91b401d6a2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.115.tar.gz"
    sha256 "66fb02fe58f18477a1ae2e2fe4ff19744c4908a57867d46b46f40e13bded907f"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.115.tar.gz"
    sha256 "ad75b10e8752f709700689db464b2f7ceec7f26ac740fd74083ca9dcc6e4ed53"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
