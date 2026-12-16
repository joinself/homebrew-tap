class ZktfSdkAT0230rc131 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.131"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.131.tar.gz"
    sha256 "c01356cc1b74af70465bab0950292b8527149d3420e7a09aedcad391633c48d6"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.131.tar.gz"
    sha256 "dc67ec3c97b40632d389e6774424f02ca3d076334bc1ac232bf867f6c2671071"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.131.tar.gz"
    sha256 "e0998965fa20632d2a0cbb7fe08503bda754994140aff2a8e938c437117dc217"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
