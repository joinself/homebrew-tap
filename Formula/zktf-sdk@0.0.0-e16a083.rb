class ZktfSdkAT000e16a083 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-e16a083"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-e16a083.tar.gz"
    sha256 "a35f82743c5db5f9733ff9d18191457cd4ae29ed96f3cc382d75661ff6cde38a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-e16a083.tar.gz"
    sha256 "4a60c326d92ee87af4fc49293da3fbd074b04d9d916c7003996e3576b5e36b3a"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-e16a083.tar.gz"
    sha256 "8acc532fe442a3a76aadf7e150a54ff6a4a48d2a89e12b26b2f507cebbe1abf2"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
