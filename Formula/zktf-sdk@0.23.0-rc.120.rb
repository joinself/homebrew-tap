class ZktfSdkAT0230rc120 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.120"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.120.tar.gz"
    sha256 "41133de2d3b52e0941feac904c57dc168892228608353ab43b578581a482952e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.120.tar.gz"
    sha256 "2c0bf77ef95afa7a0708ef1b65fd40a8d7ca926f07391d298ac86b1d4798a5bd"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.120.tar.gz"
    sha256 "7d3df774d7d23c8135237028363210f7319ca2cfa4e6912e0e4f68314aaa8083"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
