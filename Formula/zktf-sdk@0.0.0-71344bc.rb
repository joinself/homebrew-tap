class ZktfSdkAT00071344bc < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-71344bc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-71344bc.tar.gz"
    sha256 "eca85ebf6c1031dfb4a9ea1d25cf3c5b87d17f3a55be3e5723a6ffd6c2633a74"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-71344bc.tar.gz"
    sha256 "07848d9ef6168129c9799dcd60b4d11d8085fe47ae5825df5434f6126087638d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-71344bc.tar.gz"
    sha256 "03e2c6a95a0e312fac186e02475443e61cdd23b2913b63dfcf8a426e7ebf4d45"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
