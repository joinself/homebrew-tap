class ZktfSdkAT0009324869 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-9324869"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-9324869.tar.gz"
    sha256 "10750f19a5656701e46b7bfd1b38fe02d0ad3827110226b466cd35c6d9cfe91a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-9324869.tar.gz"
    sha256 "1ee32fc1ed1730c35c907fa5031a5ea18b7183f9223d7c915a19be255e554f23"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-9324869.tar.gz"
    sha256 "4ed00177c5e2295128cd0d4fe5aae5019754cb87c196f8d7764f9fb452479530"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
