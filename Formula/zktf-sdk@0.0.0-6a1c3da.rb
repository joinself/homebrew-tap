class ZktfSdkAT0006a1c3da < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-6a1c3da"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-6a1c3da.tar.gz"
    sha256 "3ac384ff28bde439daf525cb693f8d3ab9e21cdbf6697e41556c19676eb72211"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-6a1c3da.tar.gz"
    sha256 "3b169bd6a04bbf55236dfc2a974d4d7a9f21b592e926d95a8bdcaafedaca2752"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-6a1c3da.tar.gz"
    sha256 "5ad9e8c4c44183e016ef8e5246e11695a8af4ffe4ce1a5f2d6caca1aa84cf461"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
