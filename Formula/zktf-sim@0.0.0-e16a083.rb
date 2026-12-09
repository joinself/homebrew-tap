class ZktfSimAT000e16a083 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-e16a083"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-e16a083.tar.gz"
    sha256 "546eb1fab10b57ddac05dc0cce52346554234450078fa843e6f2ee013ab16fc2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-e16a083.tar.gz"
    sha256 "fa9709b4de52e5a37383eb733fcbb70543423fc6aaff4beca628e165387e2311"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-e16a083.tar.gz"
    sha256 "21d178d856d958ca8a12036fe29f17c6c06924bc6f65a3270fc1112025094a63"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
