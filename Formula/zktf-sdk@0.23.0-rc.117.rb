class ZktfSdkAT0230rc117 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.117"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.117.tar.gz"
    sha256 "28892572b7b77f446e7521dcbd448e59ec38c7dc0189cc700ede0afc5c472c97"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.117.tar.gz"
    sha256 "319cd5021a6a57970b5494df0f6a1cabc149724bb232f0200f2df0ef51664ea3"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.117.tar.gz"
    sha256 "0bba4107134da0fd2f323e16f8e609140f7c1664c4cbdef44103319b44f372bf"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
