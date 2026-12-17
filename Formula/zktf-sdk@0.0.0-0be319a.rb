class ZktfSdkAT0000be319a < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-0be319a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-0be319a.tar.gz"
    sha256 "f3d91326291fadfd8c27c9c18652976cb15404a14535f2281c9688fb2043c71c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-0be319a.tar.gz"
    sha256 "ec0dc3fa572ae712d2191eb810f8519eb7c44baf0f314479dddf67045184ed3d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-0be319a.tar.gz"
    sha256 "c237d8497a63470d5a2dd285fe1a44c29f0ca737e687fbc21a17c08df61d0ce9"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
