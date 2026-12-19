class ZktfSdkAT000a786831 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-a786831"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-a786831.tar.gz"
    sha256 "240a5613b51b58cf1f0d0763805fa704229adc101f318cabd9c0213f6a8f496e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-a786831.tar.gz"
    sha256 "e44a0be6b076db5b62719fff8aa2ef9d2eb2a7975e949bdec2d149937033d2ca"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-a786831.tar.gz"
    sha256 "411d837e853031b1e200283501f072c572c2ebe570fbddc8f0925fa4b5aa1b9a"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
