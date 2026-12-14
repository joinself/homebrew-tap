class ZktfSdkAT000ae443d3 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-ae443d3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-ae443d3.tar.gz"
    sha256 "06806a0475d128cb59073203e8541eee24e51bcc6263748d83dd962060841d05"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-ae443d3.tar.gz"
    sha256 "c7264c89a5b7b8ce1728ddd284fe124d6062106ded3624752fd576f34ae28fa3"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-ae443d3.tar.gz"
    sha256 "490a414bd61a3633cb7ee5620d9b8494bd7efcec70ca23171678e8ad52459951"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
