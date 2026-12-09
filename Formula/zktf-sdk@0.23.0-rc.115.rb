class ZktfSdkAT0230rc115 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.115"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.115.tar.gz"
    sha256 "8e9aa3c498cf62f90055fe53cae826c55cf9304fbc462a282d20e80f924618d0"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.115.tar.gz"
    sha256 "04fd183998ad84edfd3b33942dd595ffaeb6175ecd97819b5bdfa407901dfdbf"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.115.tar.gz"
    sha256 "786983792e6577a90cd2c16bffdeb52d0371b828938ea12fd6e4541df0bd8d02"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
