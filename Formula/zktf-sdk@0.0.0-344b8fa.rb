class ZktfSdkAT000344b8fa < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-344b8fa"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-344b8fa.tar.gz"
    sha256 "b8421c000bf20ac00c56cb5c300b72198661fb92b8d3f6cd1d9eb8128beeef51"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-344b8fa.tar.gz"
    sha256 "b70024beedd1341f9a0817986b86ad7c6bbdc663699f0c95f04dc3e0d1d5ec3c"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-344b8fa.tar.gz"
    sha256 "965f64fd6c11e43add372445458d6433158c72adf35f78586f4323970e69ff4b"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
