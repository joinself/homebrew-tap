class ZktfSdkAT000edcf509 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-edcf509"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-edcf509.tar.gz"
    sha256 "057dd6e05d263fbe7108c07aa8a9cbdb5ecf9a0b5e5213f224e0c53f5d283784"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-edcf509.tar.gz"
    sha256 "5907a69c67df04c9cb6dacc4d4e84b08d755ea9fe609a41a39416136ee184bd8"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-edcf509.tar.gz"
    sha256 "0c3f3e8ff277b6765f2375601e9dc95f39446be8284528a1f4caf6db96d55c10"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
