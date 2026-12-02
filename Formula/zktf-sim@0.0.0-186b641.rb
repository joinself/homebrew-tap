class ZktfSimAT000186b641 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-186b641"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-186b641.tar.gz"
    sha256 "4e0dcb527ef424a622961244a9c65561705f6bf8bfdde30df647c30abecff4ff"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-186b641.tar.gz"
    sha256 "828884c40732d3e3ffaf7c8e5f5d8daf744bbf71b70e450678a7b9195bcfb8eb"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-186b641.tar.gz"
    sha256 "ad01b13f9b4347316703b349c1fdfcbe05a24d9c1d295a42e0728e9c4cde93fc"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
