class ZktfSimAT000afbabaa < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-afbabaa"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-afbabaa.tar.gz"
    sha256 "b3d2ec346123173e4afa4e8d3c822f60e8468ac10bd4239a77d1bb8d7a9cf12a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-afbabaa.tar.gz"
    sha256 "4169a71e02ad092b67c04eff829102365ad6daae16fde1755694eb4fbe6c11bc"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-afbabaa.tar.gz"
    sha256 "0593d4f113253223b82aac991d8253e2bd2dd4607f99fa56e6f4843cf8a9b4e2"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
