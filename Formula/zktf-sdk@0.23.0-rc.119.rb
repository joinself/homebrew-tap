class ZktfSdkAT0230rc119 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.119"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.119.tar.gz"
    sha256 "e5042abd805e9f22ef7db51dcc16daf5935f013a0155837565f622822a64062b"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.119.tar.gz"
    sha256 "6d1bbe9ef039396272108048de725b87d08880d251a0a3060bd46d39341bc7ec"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.119.tar.gz"
    sha256 "2621259ae4f6f13ccd3281795e21fc63f1562642f1d9472a1bd58c32d0f20650"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
