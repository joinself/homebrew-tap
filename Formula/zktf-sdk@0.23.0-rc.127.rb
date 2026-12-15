class ZktfSdkAT0230rc127 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.127"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.127.tar.gz"
    sha256 "40468b86c3ddcb3c1098bbd85ef9d844f83acb98b42d903bac2864181f7a7236"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.127.tar.gz"
    sha256 "415147e346cb4b4a8b2cda5a41894faba4a31fc10c1fb55e3f8f5b1ae1d11b1e"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.127.tar.gz"
    sha256 "fed43a846f5e6e6cced5d4b6bb41f16018fdbc1559ea7515085d81237ca041b5"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
