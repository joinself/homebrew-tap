class ZktfSdkAT0003d4b97d < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-3d4b97d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-3d4b97d.tar.gz"
    sha256 "5f3d244937d70d2f67162050b9e0d65e8f3403d55ec653f210f43eee7e5944e6"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-3d4b97d.tar.gz"
    sha256 "5025b3ec2940fb5c1a7c362cb0e47b3ccffb6b49d63d34296dc421604666e57c"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-3d4b97d.tar.gz"
    sha256 "0a196f16e8ba0b7254c414df32efb624f0fe71ab92d2a39bfe969e0c4aef8d68"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
