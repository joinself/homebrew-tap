class ZktfSdkAT000ec19d73 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-ec19d73"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-ec19d73.tar.gz"
    sha256 "4ac82e2506b2d14d4d040f09a5f447aa77c6c6800a3814bc823e04e890360c14"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-ec19d73.tar.gz"
    sha256 "b436d527aab3430cf382b657190aa42effff182962244d091690685285fb2dde"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-ec19d73.tar.gz"
    sha256 "4fdcd714df6f7ad220d34ba5bfa5bb11dd7ab201436448e78b1b59fcdf25afd7"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
