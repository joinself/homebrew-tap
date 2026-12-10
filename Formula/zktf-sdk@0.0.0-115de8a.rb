class ZktfSdkAT000115de8a < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-115de8a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-115de8a.tar.gz"
    sha256 "337d1dda1d995f2eef07d70a91b068cbbc84f4c718fe1b01fc6e324b7a919217"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-115de8a.tar.gz"
    sha256 "c4a08cd5c8b9bb474bfe28323517fdfa1a4a08849803d2c44971299713a23f86"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-115de8a.tar.gz"
    sha256 "e7580eb98fdcf96b07fcaf10d7735cf981e898c1f618c6c87e10e17e50b8f58c"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
