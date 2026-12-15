class ZktfSdkAT0230rc126 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.126"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.126.tar.gz"
    sha256 "f0d15b95ad04ff15192a15a9f58fcdc5e3332d56b00e276e089d27323730af7e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.126.tar.gz"
    sha256 "c6bfd1ff1c98bed2d0f1601697975de111baf491db6ae7c8636c3be8de44a335"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.126.tar.gz"
    sha256 "a123c4bb3c2a56708014498a81aa731661c94f59823d2ec7a3000163b764f298"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
