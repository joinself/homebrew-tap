class ZktfSdkAT00093fb50c < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-93fb50c"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-93fb50c.tar.gz"
    sha256 "7a38c2faa9d199793abfb399dfe54cb42a7ab9cabf681b21f0b944a569d966c9"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-93fb50c.tar.gz"
    sha256 "b41a9f87f3e60ab58dd8669326a4b35e47300f5a095e2fc9d843da4ac7fbfa28"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-93fb50c.tar.gz"
    sha256 "1b58bb8989118ffd07c186b0b334ed923a7367ad4e55391749ff20ffac46dbd2"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
