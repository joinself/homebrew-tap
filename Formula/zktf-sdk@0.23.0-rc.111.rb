class ZktfSdkAT0230rc111 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.111"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.111.tar.gz"
    sha256 "8bd2499d7b517aa11ad1ef128db81f25639cc6d617b0588765c53bcfe341e299"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.111.tar.gz"
    sha256 "90bd74b354f020382d39469026147da3863520a6ff34ba3f10d699b4efd883eb"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.111.tar.gz"
    sha256 "e4e5c0d239cf1165f818821f5e2fe055839a5592e57454a1d1b98ad7f031afe0"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
