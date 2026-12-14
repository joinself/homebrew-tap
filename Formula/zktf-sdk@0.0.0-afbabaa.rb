class ZktfSdkAT000afbabaa < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-afbabaa"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-afbabaa.tar.gz"
    sha256 "c8c58df4de886bcf3d33825798d6ff74835b0c9fd27b91b3b0c34a10d8503a15"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-afbabaa.tar.gz"
    sha256 "df2bc4e9c3ab950f173c0d8314050fc9f6f7160376131248c60ca29f13a5fba9"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-afbabaa.tar.gz"
    sha256 "d6f25d558d7a8311a1ef840f4d569cb52129a9a9f550f2589d8000c80b769d4b"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
