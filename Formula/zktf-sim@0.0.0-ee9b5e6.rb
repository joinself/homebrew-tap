class ZktfSimAT000ee9b5e6 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-ee9b5e6"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-ee9b5e6.tar.gz"
    sha256 "1fc48436248414010d7f7b5a2479da22b924d5970f74ddc29d9dd5ee87bf1132"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-ee9b5e6.tar.gz"
    sha256 "015583874a9c4e2f8356ec249bf28b6d37adec8e5fa92925cf46609a1477fdbd"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-ee9b5e6.tar.gz"
    sha256 "40c2685d1d482f501e9c39d5f4a27ce623f5e72178ad4405e776802f434a15fb"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
