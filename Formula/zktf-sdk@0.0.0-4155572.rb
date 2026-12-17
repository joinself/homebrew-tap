class ZktfSdkAT0004155572 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-4155572"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-4155572.tar.gz"
    sha256 "a00eeba2edd7f9bde03cd6f76458cea16e251fa0d5205df3a0326a77266fa392"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-4155572.tar.gz"
    sha256 "eb733a984c7aa52af10faaf26f0817efe7b960b98bc82c49f203303488eb57fc"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-4155572.tar.gz"
    sha256 "c36680839682e5afe38a87700c10c2ddb5b46fd998f5073da6055178bcfe9cb0"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
