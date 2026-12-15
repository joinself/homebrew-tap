class ZktfSdkAT0230rc125 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.125"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.125.tar.gz"
    sha256 "70c909b3a7c2b6cf7d8b6be8f6cc460c4994f82b22fe7e9516b15cb6bde3efc7"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.125.tar.gz"
    sha256 "31b41926581d6b72f30c078181ae2674d0e3650c91addbecdf7933394f22322d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.125.tar.gz"
    sha256 "09bc871b41b21d2190acde73d37598893408f91646fdb7c4a8ee9b025e06acc0"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
