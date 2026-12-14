class ZktfSdkAT0230rc122 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.122"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.122.tar.gz"
    sha256 "97f0e328da19be6d98a0c34626ccd64793eb44a1e1d7012e54804bfaaf2634c1"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.122.tar.gz"
    sha256 "78ccdc4b0e41e8f8c731f37c36382592415ad950d3710b158effd709062ac250"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.122.tar.gz"
    sha256 "e8614b3f52bf40c45f075934f18b83b9d2165cf61bd51e1d9d362206d35d3855"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
