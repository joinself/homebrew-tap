class ZktfSdkAT0230rc110 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.110"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.110.tar.gz"
    sha256 "e039c0b73b0e978ce1ffb5a3131c49dbf442953e7fa8f3344570f387abbac090"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.110.tar.gz"
    sha256 "62e079867b4ef8b5cf8f0445b36523d6beb6d4de06b041bcf888d4b62d49770b"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.110.tar.gz"
    sha256 "41ee18e3abc8852c347dbee507c1a84c6550be28f34ed828b0ac1426f7ea17ab"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
