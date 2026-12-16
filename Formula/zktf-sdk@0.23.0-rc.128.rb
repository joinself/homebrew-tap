class ZktfSdkAT0230rc128 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.128"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.128.tar.gz"
    sha256 "288a2614f2ae0e29cfe7e355055470c40f1ae46b520c91d698504360b9a29425"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.128.tar.gz"
    sha256 "20f0c6fdda3b954830cf03352bf12bf7c5218a3eb88628f9823af6bb7c394610"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.128.tar.gz"
    sha256 "5dd8a952968d557ce3422c1930b4fb69afa4839df9d7d014e6c33a6f19028cc8"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
