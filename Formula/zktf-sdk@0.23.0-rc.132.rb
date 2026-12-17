class ZktfSdkAT0230rc132 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.132"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.132.tar.gz"
    sha256 "dee566195ebae8557c9bd8de0b4218f03a530b748d4501ad2ee514cb38253588"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.132.tar.gz"
    sha256 "4d9bff9a402f10ce712d79b78dcbb755ccf14239283196cf26533390ba8ff18d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.132.tar.gz"
    sha256 "480d8ba9f98a26fbb9d907389dfff665f915fa2120d267b9adb7e7e193540efd"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
