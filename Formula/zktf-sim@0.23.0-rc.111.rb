class ZktfSimAT0230rc111 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.111"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.111.tar.gz"
    sha256 "4b51ad6575c83a362154ad97710db8b4e5a3bcca3a56c4b2431a2ccc634e03c4"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.111.tar.gz"
    sha256 "edc3600274fe91fb0abe30ac4c295181069c06afe187fe08c2a212ed41d41db6"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.111.tar.gz"
    sha256 "a5b2f88f5215eaddd0a6f62a775507abd76170f1a0d27fd1619c8af4b448a68e"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
