class ZktfSimAT000db56ed9 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-db56ed9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-db56ed9.tar.gz"
    sha256 "917a20a99f4f4c0d9474c569d1a67cd74394118611482da5199f45ff50075171"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-db56ed9.tar.gz"
    sha256 "46a88972aa173e8fcc543d1acb54881b860efd9e550a917e0a6a2b0aea51c53a"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-db56ed9.tar.gz"
    sha256 "66da7ebad6b08c777e043d85424d40843adff6c54301dba764cc4e1036be2813"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
