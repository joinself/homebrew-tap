class ZktfSdkAT0230rc130 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.130"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.130.tar.gz"
    sha256 "c99cdb77f6169bb735e59638a667d6f482c7134898a54a08fcdd56ca218ca41e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.130.tar.gz"
    sha256 "286475d14f17c288a0b7e5d81e1fdea2413a3c8e2152de8a514d10cdb4172405"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.130.tar.gz"
    sha256 "ec3284d1d8eed84eab1a3229fb1f5e689f144fbf98286e79e7b365073546db60"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
