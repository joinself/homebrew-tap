class ZktfSdkAT000034acf7 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-034acf7"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-034acf7.tar.gz"
    sha256 "b25a53d0d6c082679f6a6feb600d05d2e748cbe676778ab0420a743eb1313864"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-034acf7.tar.gz"
    sha256 "6f7d7474ebc4251658f96299882d150714084345d1ed0841054eeed3cbfc125b"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-034acf7.tar.gz"
    sha256 "80b68c600099a6fb4a5c1c6a315bc575c5d0e71055e837ecc61ae4320e0807cd"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
