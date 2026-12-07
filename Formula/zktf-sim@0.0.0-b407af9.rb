class ZktfSimAT000b407af9 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-b407af9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-b407af9.tar.gz"
    sha256 "2e2068817ddcd0f7b1371691e00d2574ca0f55ca637bdba284dcec06b61150e8"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-b407af9.tar.gz"
    sha256 "999e525f376b357a5a585b3ee243082768893465ac179f0babca7460a111fb6e"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-b407af9.tar.gz"
    sha256 "08063f4a01d94da60e4fa52b5cd48971691410765a4317cc2f12896042628dd9"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
