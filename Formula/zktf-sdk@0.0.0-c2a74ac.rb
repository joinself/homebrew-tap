class ZktfSdkAT000c2a74ac < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-c2a74ac"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-c2a74ac.tar.gz"
    sha256 "37716594d84b33660d6c82ffc58ef25b65123008c433b95c0a043dc2628daf1b"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-c2a74ac.tar.gz"
    sha256 "3b76b7f8c57d4e698e7f334ce783ec0828aa525f46e6df48af8716b35e2db041"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-c2a74ac.tar.gz"
    sha256 "81d3daa48b156aae29026a45e953037059955df7bf3053b6dffd36396e3cbeca"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
