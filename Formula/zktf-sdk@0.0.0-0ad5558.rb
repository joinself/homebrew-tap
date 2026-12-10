class ZktfSdkAT0000ad5558 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-0ad5558"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-0ad5558.tar.gz"
    sha256 "807785d41a4b7483774695ad4f07a6bb26e09c4420aab1c4b8eda0b220a554b4"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-0ad5558.tar.gz"
    sha256 "d0d6f068df6f0db671536c67e5f0682aafc2f1a3b1c191cacfd24c55082fd268"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-0ad5558.tar.gz"
    sha256 "b7c073b3a313c7f11be72c2d3d064f7018c8e79f3640a25762d77f3c26725ee1"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
