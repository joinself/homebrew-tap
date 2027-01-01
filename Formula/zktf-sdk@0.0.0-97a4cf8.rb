class ZktfSdkAT00097a4cf8 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-97a4cf8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-97a4cf8.tar.gz"
    sha256 "f86b61fd18685855dbacd1bdbb44890024fcdf52d0e265f5bc798a53c26bf8c7"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-97a4cf8.tar.gz"
    sha256 "ec9dada0ac25d538e25a5c4fdee114825131585b2241436012a26b32d00452a9"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-97a4cf8.tar.gz"
    sha256 "b266cdf92f23aace64a07d03a49d7574479af6004cd3bda69f227bb1e1aa8f25"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
