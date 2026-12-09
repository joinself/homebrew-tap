class ZktfSdkAT0230rc114 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.114"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.114.tar.gz"
    sha256 "48a76cd814a680070d778553a4a845361e6a26d6508be1fa09c4b466731ee7c6"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.114.tar.gz"
    sha256 "4e9ae1aa07a98e0e7712898bab83745d951d219c328bc30497b3e4cc3fd63315"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.114.tar.gz"
    sha256 "16bcb013c2946b8db39b9094c36ea90e020905a72abeec104f028bd034b84999"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
