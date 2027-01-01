class ZktfSdkAT0002ffa957 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-2ffa957"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-2ffa957.tar.gz"
    sha256 "42ecf900062354eab5be4286e787c0a9e65428f245dd7eaaf13f17db22a0e057"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-2ffa957.tar.gz"
    sha256 "9b0ae1c79d3b8860ba5f4a10cd593e61ae06055632a74c7db0452505589cf660"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-2ffa957.tar.gz"
    sha256 "2e05ef9c7c1699b55211f3800756bafd7002547cbdc718032af71a7239de34df"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
