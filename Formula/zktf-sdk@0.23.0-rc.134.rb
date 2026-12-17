class ZktfSdkAT0230rc134 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.134"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.134.tar.gz"
    sha256 "44ad3a2342d3fb5ab28b762b7fffc5c2a6e6ca844631806960ddefb943eb22c5"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.134.tar.gz"
    sha256 "299072e69d34d806ec573366cfa3cd376c142767facf23e7ca286e80ecd05e78"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.134.tar.gz"
    sha256 "10abbc04fc3ccc57de58000b5f47a3d7288b6bf7e5f91e309ab19282a4b1a4bf"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
