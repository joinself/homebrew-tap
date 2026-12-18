class ZktfSdkAT0230rc135 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.135"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.135.tar.gz"
    sha256 "bdefa175ac137c09c8d6878f3d1df92e8b6bd0aed63a1439da1daf912e7d7240"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.135.tar.gz"
    sha256 "7c6b31f88f4c074b97d3713c68fd5f8b0c172ca9a62ba1a76e86262f2a5481cd"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.135.tar.gz"
    sha256 "f91fe243fecf2d8ab9d4d258f266a4ebbd8612f50eaae6040beaa9a70949527f"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
