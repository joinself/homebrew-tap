class ZktfSimAT000d5f41ef < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-d5f41ef"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-d5f41ef.tar.gz"
    sha256 "1fcc7256d0042b4f6f46003d78d3485d7c39b1989a22a0f19e330fba7bd03b07"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-d5f41ef.tar.gz"
    sha256 "94c48b350cde90a7ad0b83567a3fa5c0a5a1aa52c359892879066c9297f2556f"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-d5f41ef.tar.gz"
    sha256 "f4e2bcd162f335afca6289603cecc31081f80ad770597044122894923db08826"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
