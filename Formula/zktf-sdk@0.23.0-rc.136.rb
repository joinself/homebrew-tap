class ZktfSdkAT0230rc136 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.136"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.136.tar.gz"
    sha256 "a91932b154ee70f59da66301b1e945167a35c8afcf688d7749b102cabb510f17"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.136.tar.gz"
    sha256 "f08459e8c37c1d4708b315e6194385641e780508daf2693d61a6ed388cb2b1d2"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.136.tar.gz"
    sha256 "f12f66f4a7fd2521afc972007cf1ab194acfaed51c71eb8b87d90de0720c7efb"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
