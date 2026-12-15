class ZktfSdkAT000902d172 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-902d172"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-902d172.tar.gz"
    sha256 "f61511f52b3a1239b6c4a9b26261790774eded03ffe27d7a30d7537e9ab11b90"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-902d172.tar.gz"
    sha256 "9e0a494ab20794bfd1afef0f3b46526742df7781f99a6458c85eba3ef0109e1e"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-902d172.tar.gz"
    sha256 "86ee6bf13264e93fce1ee1e4b513663c3aac80db00a14b9fda8e50a1fe9ac432"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
