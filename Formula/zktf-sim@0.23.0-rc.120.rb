class ZktfSimAT0230rc120 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.120"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.23.0-rc.120.tar.gz"
    sha256 "388701a46a28c0ca1e644658c3c0646f2bec5516ee816928dd08d0c33883399c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.23.0-rc.120.tar.gz"
    sha256 "fb1f43103b7a00ac83b8e42943658484a089cbc7a1368e001f34b999ff5711e6"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.23.0-rc.120.tar.gz"
    sha256 "410394e897dc3e403e22f3aeff9c1f7e2840b4d254d005d35eb6c2fbacd3604d"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
