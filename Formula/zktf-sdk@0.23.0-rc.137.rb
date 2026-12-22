class ZktfSdkAT0230rc137 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.137"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.137.tar.gz"
    sha256 "18f8ebbfb77193f8ee4a70f7273929dec778f813d37d2980c5b6f15dc422eb33"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.137.tar.gz"
    sha256 "5a1c3a08fb666ff5ade1cb2daac87ba67e62c2ae526867e089bfe98625fbab24"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.137.tar.gz"
    sha256 "922ecc05e27fec3e0acf796ee3171fec3a1e95a33b1159bb97f849ad04800219"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
