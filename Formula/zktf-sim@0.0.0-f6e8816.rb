class ZktfSimAT000f6e8816 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-f6e8816"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-f6e8816.tar.gz"
    sha256 "a835429430a73cf5d1b3566eb56971369016180e92d91c9be72f7f11435caea1"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-f6e8816.tar.gz"
    sha256 "9cf231be012ece026051b4367b9dae856dec7a45e9638341b4f3be931338ef5d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-f6e8816.tar.gz"
    sha256 "8e348d4d458c4ddfda1fa43cec715319013bb4cca4787a15d8226a15d31827d5"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
