class ZktfSimAT000ab41eb8 < Formula
  desc "ZKTF Sim"
  homepage "https://www.joinself.com/"
  version "0.0.0-ab41eb8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-apple-darwin-0.0.0-ab41eb8.tar.gz"
    sha256 "a66169a946fe73efd2425fe3ead731bfd0988a43f4507e872471f553c4edf36a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sim/zktf-sim-x86_64-unknown-linux-gnu-0.0.0-ab41eb8.tar.gz"
    sha256 "5bc98e4846c52daa08ae52c5c52219e76be90bb8eec45a06f8135a41c02246d0"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sim/zktf-sim-aarch64-unknown-linux-gnu-0.0.0-ab41eb8.tar.gz"
    sha256 "94d805baf434469d7492a3d4ba87ed4f3b1d98625cfcb99e5e5ef3bac6008d0e"
  end

  def install
    lib.install "libzktf_sim.a"
    include.install "zktf-sim.h"
  end
end
