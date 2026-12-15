class ZktfSdkAT0230rc124 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.124"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.124.tar.gz"
    sha256 "729bf44d838f42e003d8774ec5fb759f73bff58421d1ad65f123e108ba0e7293"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.124.tar.gz"
    sha256 "f6ca7036abbdc02b2dbf878a28657362549b92213b930cd8f045bf6dcf58dc18"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.124.tar.gz"
    sha256 "2efbc2733efa1a395d4e569451bb4990a3f21ee5cfcfe4e0648f27b07b78684c"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
