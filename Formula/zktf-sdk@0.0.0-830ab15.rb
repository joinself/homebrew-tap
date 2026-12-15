class ZktfSdkAT000830ab15 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-830ab15"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-830ab15.tar.gz"
    sha256 "d4912e2f1b8b3f2713c9c5a268e565e2cb66f61f5a9749a9d0332c0e1c79dc96"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-830ab15.tar.gz"
    sha256 "0c9f956bfb343896076bcc24f130c12aca8579b615c1f5edfe8fcebae3c5b479"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-830ab15.tar.gz"
    sha256 "9be73cacb794055a9d554bb570973f223d8bd98938770ec0090e15010f660f6e"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
