class ZktfSimAT00024b6eb9 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-24b6eb9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-24b6eb9.tar.gz"
    sha256 "dc4da59b9e9dbf73b94d20155693bb54e35288ba2c0cae4ac5a97d3b5f1fa04a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-24b6eb9.tar.gz"
    sha256 "5fe3c2c7b09568641c2239446d13d78194ad6a4da589fb1de9629623ad7b1173"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-24b6eb9.tar.gz"
    sha256 "87490380c907f6d567ea92a514e344b8853fdcaecf0b6e74fc8998879e605dff"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
