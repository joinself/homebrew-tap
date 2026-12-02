class ZktfSdkAT000186b641 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-186b641"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-186b641.tar.gz"
    sha256 "fd8f7f4afec8c5da20da3040eae425ab13a4688fe40e5c4d5ed73c3889b67e07"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-186b641.tar.gz"
    sha256 "2441ce7208770a3d37c3c198d43f3a970a171000c059883c94671b6657337e93"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-186b641.tar.gz"
    sha256 "664046bceb67d745365d716615c4d6e92b40b4e2c137349c16b44f1239439815"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
