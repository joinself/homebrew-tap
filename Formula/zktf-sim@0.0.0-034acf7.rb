class ZktfSimAT000034acf7 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-034acf7"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-034acf7.tar.gz"
    sha256 "7688ab2d47655c02e99ed76645a34d819f333ec04192e0100009b92bfeb2d52e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-034acf7.tar.gz"
    sha256 "b96dfb574807733852aa7acae18f954ab8286ffbdf9bfb8301eecdcb514ed053"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-034acf7.tar.gz"
    sha256 "bded3bcc42dbb62ba3d383908cd8b8176cf8217cf0a37905f7333f6744edf453"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
