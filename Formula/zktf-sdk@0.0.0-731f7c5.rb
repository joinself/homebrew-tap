class ZktfSdkAT000731f7c5 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-731f7c5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-731f7c5.tar.gz"
    sha256 "e0e78546688c75a01aee6e3bc46b20b7db6a2df9e29a0624434984aedf908679"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-731f7c5.tar.gz"
    sha256 "bf8051d9076d0dc8fac7568b1edd87842d8ec82ba7c74ad4e522b092c42deaba"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-731f7c5.tar.gz"
    sha256 "05770c1dd1cb95c1dfcb8470559c8ab7dfdaf7d7e154e371f60bbecde0ef7036"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
