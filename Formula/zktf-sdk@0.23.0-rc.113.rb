class ZktfSdkAT0230rc113 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.113"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.113.tar.gz"
    sha256 "bd6d2e167ac70b1bd4d6ae4cea12c39743d7dce7a0f72294615815d210ddf828"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.113.tar.gz"
    sha256 "7ae92b5d7766032487e7ac79f378e404a08cffb7f8a32519a6523cc54d234887"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.113.tar.gz"
    sha256 "39a7d007cc0101446513e2f1c168fc7eb514e4f082913329b314f95891cd4c52"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
