class ZktfSdkAT00015c641e < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-15c641e"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-15c641e.tar.gz"
    sha256 "a4e96a75b2332fc21c772b32e29913c9755d42fa0c5d50b2756237725141a43e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-15c641e.tar.gz"
    sha256 "258500d5e3d8bc984effda0df762547354fa6c03f9eab3f93c1f2c2add98f441"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-15c641e.tar.gz"
    sha256 "ba5b7a34bf43b9efcf2e1d801d4c8be492eea17ecf4485f7263c216e0a8162b6"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
