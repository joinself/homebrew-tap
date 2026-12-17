class ZktfSdkAT000ee9b5e6 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-ee9b5e6"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-ee9b5e6.tar.gz"
    sha256 "7c3ea675091fd660bacedbd5a3e3b909509807632d5e5939914ea69ab0ed50a2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-ee9b5e6.tar.gz"
    sha256 "7fc1a8a7cba2aa1b0fa572ce9e6a5a9262029778afb4658f821cb3364fdb47c4"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-ee9b5e6.tar.gz"
    sha256 "1763054a2c5b31039a9976fc986c67e504c4c4cea6bc994daeef03913e0c26f0"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
