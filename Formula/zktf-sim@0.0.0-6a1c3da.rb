class ZktfSimAT0006a1c3da < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-6a1c3da"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-6a1c3da.tar.gz"
    sha256 "3ad9b041ba3fcb151fc275dc92e375626d59cfb0a2e61c0c566f7598aae30f04"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-6a1c3da.tar.gz"
    sha256 "007137822c495a58ad7ee34c2d9b623d60e2bf52b02d328d930e11b45f61d4c8"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-6a1c3da.tar.gz"
    sha256 "235735857fe143d071779821a51dce42a96189beb37eab32585990c463a64118"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
