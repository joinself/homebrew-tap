class ZktfSdkAT000d640502 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-d640502"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-d640502.tar.gz"
    sha256 "bbde81636a14c187d19550174908923f424b0c8aa0aeea1475a4b236663e3311"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-d640502.tar.gz"
    sha256 "a8a34255dae8e87711dd1172f85dbcc03fbe0f1653f5fa8b0011abcd12cdf6e2"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-d640502.tar.gz"
    sha256 "75755d2901056c8fb9faffe431c5eccafd155b559590ae30066eeffbc5f0477d"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
