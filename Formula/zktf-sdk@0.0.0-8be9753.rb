class ZktfSdkAT0008be9753 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-8be9753"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-8be9753.tar.gz"
    sha256 "f20b860b1eab953061e536229fbedc9733416e111fda923968b6bf5c8df17f3c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-8be9753.tar.gz"
    sha256 "de5a5077c666ecb9a413e8a1ffb7811177f9befd0e82e8a33c7a7ded37bb59fc"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-8be9753.tar.gz"
    sha256 "006e70724ec0b343c072cf4cb59520b70a15f630a0d01c2b85d6ccca9e3cc481"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
