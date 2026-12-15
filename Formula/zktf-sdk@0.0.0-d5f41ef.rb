class ZktfSdkAT000d5f41ef < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-d5f41ef"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-d5f41ef.tar.gz"
    sha256 "0592e5522d69406b712ce5a3c61291d99bba51903fd7a14fc1c6d5050c727560"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-d5f41ef.tar.gz"
    sha256 "ace8ce6f4bfa230efd047ea8821cf3f8e9cbadfd75440ff5faf03c7241c0057c"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-d5f41ef.tar.gz"
    sha256 "7d8e886646afa8d46dee12bbb900c001d1c2d47ef1aa09928c5db95b056610d4"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
