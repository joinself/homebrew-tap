class ZktfSimAT0230rc116 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.116"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.116.tar.gz"
    sha256 "df0787fb95ed48e82d4c530864908f6c582a347ea7a35c4c202a7681567735b3"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.116.tar.gz"
    sha256 "67b9e1c42a30522988ebb4eb164b45b0587272f202a1aed0fc57a8aa53c1b689"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.116.tar.gz"
    sha256 "3fa0cf4bee9eec65b7e9edd18f505c82cecaeb59058e5e6ef66d2ac1c6ba491b"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
