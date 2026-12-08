class ZktfSdkAT000ab41eb8 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-ab41eb8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-ab41eb8.tar.gz"
    sha256 "fb324c88134b94e4d92b36e554687c096c95c8c955fe10f6bf69c7bd3365b482"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-ab41eb8.tar.gz"
    sha256 "19eca1799b75289fdd3efed07f00da576b1188c5f53fd0968cadc1710bf13852"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-ab41eb8.tar.gz"
    sha256 "d20dc061ae37f1cdbf9fcd397c189d1515e400f4e2807cfcf6d147d18723fc03"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
