class ZktfSdkAT000c48db58 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-c48db58"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-c48db58.tar.gz"
    sha256 "246ddc20fc02194128a1fec63882ccf5ad7ac97dd60d1e0494c723fb192be510"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-c48db58.tar.gz"
    sha256 "3f6cfdbc1c89d46b4cbe47811d94aa4dc2cfdd4f1441831f59598c213eaf8e4a"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-c48db58.tar.gz"
    sha256 "ccac4b86f42c38ac34155400f942200690c02836b1b305f0bc47bd681b876254"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
