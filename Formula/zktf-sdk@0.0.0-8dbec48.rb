class ZktfSdkAT0008dbec48 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-8dbec48"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-8dbec48.tar.gz"
    sha256 "80e48e5ae9cf81ffa9af41ba96efa874160beda3e841d4c9ee1f235497f17f1f"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-8dbec48.tar.gz"
    sha256 "4ca45a3c2943cdbf2e0c73309be093077137be6b6b9c7e48ca8afa45432aa6bb"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-8dbec48.tar.gz"
    sha256 "1f290fa00804a13a80679cba842d4b1d8e57e06dc096fbabb753cb1dc04bc68a"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
