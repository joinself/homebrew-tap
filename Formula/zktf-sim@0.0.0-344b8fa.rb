class ZktfSimAT000344b8fa < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-344b8fa"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-344b8fa.tar.gz"
    sha256 "4a23c55efdb4e79360bd59361e7ebe6c0e2b99c56fc11c9d28f4147e71bd0a44"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-344b8fa.tar.gz"
    sha256 "975bb22c9e209f7fca0c4a9f4202782bd0a5307cf76b5f8af413f1f54410b2dc"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-344b8fa.tar.gz"
    sha256 "1b35b1f1eecbb207f281f843d6908f162077f1fd10e36a9483fc6886112b76fc"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
