class ZktfSdkAT000b407af9 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-b407af9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-b407af9.tar.gz"
    sha256 "f04f0536f66b3a88b78740113d5ab48bfbcbd1f11445941e484c5783602a47e7"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-b407af9.tar.gz"
    sha256 "d3eb46883ade51b7f3729bf69953ac9335f4c0b2238477dc24e081bfe07bf321"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-b407af9.tar.gz"
    sha256 "6794e15623deea7faace0e003145821a98bde22522a08bf082f53909a3d1093f"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
