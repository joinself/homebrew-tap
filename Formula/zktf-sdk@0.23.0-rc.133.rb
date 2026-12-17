class ZktfSdkAT0230rc133 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.133"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.133.tar.gz"
    sha256 "3e8f6e9530b1edaa7041ee2b8bdd3f449cf86ac260a2b4afca1648b523383d72"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.133.tar.gz"
    sha256 "02e0ca807f6358c87903bca6d7351a07198efde397772a76ed3869175d2d1223"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.133.tar.gz"
    sha256 "a836584c60f73d685f29a31528fb9b6106f0667bac09f998c35ce4666f247e00"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
