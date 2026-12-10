class ZktfSimAT000f8629cc < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-f8629cc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-f8629cc.tar.gz"
    sha256 "456c010571332bd206024220dafcbaf9d9220aeab207285d4a5194926ed58229"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-f8629cc.tar.gz"
    sha256 "541a167d23605bbd0f43469b3199b6af8298432ffab2b9301cb50d78165f0ff5"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-f8629cc.tar.gz"
    sha256 "2fb4bdc5bf5ecc978d43e4f46f34fe1e6473c753f77f511c2f8d717a25dca23a"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
