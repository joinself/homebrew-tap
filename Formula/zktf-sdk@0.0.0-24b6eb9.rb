class ZktfSdkAT00024b6eb9 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-24b6eb9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-24b6eb9.tar.gz"
    sha256 "152db51235db5eff063b8aefbf7c51220516b90dfaf6d71d94e3a614e2d90fc0"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-24b6eb9.tar.gz"
    sha256 "b27c16b63a269591be16e66cbad3379f34c2a21e3f20eba6ef59961b4f9b08ca"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-24b6eb9.tar.gz"
    sha256 "20586646cd3bbb2e65b2b90e20f9be0d7093904d32cafc72ebc3240cfeb9059f"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
