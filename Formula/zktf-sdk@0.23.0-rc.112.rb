class ZktfSdkAT0230rc112 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.112"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.112.tar.gz"
    sha256 "31d0ff81f023f6c184815298280d375a675a473a14da5b51c43e09c278fc19c4"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.112.tar.gz"
    sha256 "a10aabe56ba6f5734f5bf275857f4ddfd68f85fbea2a7431cd53f4d1651b2274"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.112.tar.gz"
    sha256 "1f37599ee77fdef2042868f00900341b4c5c8132120b1cce9978b3e2a2429ec2"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
