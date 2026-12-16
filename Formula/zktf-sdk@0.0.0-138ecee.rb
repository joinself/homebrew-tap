class ZktfSdkAT000138ecee < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-138ecee"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-138ecee.tar.gz"
    sha256 "90b1ecc8ba40186be1ceaaaa6088a40990f850e6bc341a6201edd8aa3755e6f3"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-138ecee.tar.gz"
    sha256 "12d47895ca57a61ab26114f555152b0a6cf82e5a34709211fd8aa2a0acfe5b9d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-138ecee.tar.gz"
    sha256 "214c5ac895a91d082eb15753dac24796bcd17a0e5c8244bebfef0109dd814c58"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
