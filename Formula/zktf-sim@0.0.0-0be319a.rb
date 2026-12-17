class ZktfSimAT0000be319a < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-0be319a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-0be319a.tar.gz"
    sha256 "cfd743ae4edb0c4d940b4c858aafa97aa0cdf62f3c02ae9851d1f0d34bb75393"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-0be319a.tar.gz"
    sha256 "c050d162fa292ce73fea58126c4510713bc72ad42a8fe57718e3248ed91a3f3b"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-0be319a.tar.gz"
    sha256 "d0214b37626d749c96cd6e39a71860cac506dc48689f39220b32f6f6106afc36"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
