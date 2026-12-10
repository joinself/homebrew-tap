class ZktfSdkAT000f8629cc < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-f8629cc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-f8629cc.tar.gz"
    sha256 "f0b19a37828b14dacd76264c6cb9d54344e241f64ab29fb56278557d845cfaf1"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-f8629cc.tar.gz"
    sha256 "a1978904ad149b8e8b6fa4a0dba1b62a587ba3b46dda38f75bf0b8e7ee22bafc"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-f8629cc.tar.gz"
    sha256 "7ef19784da902b79b1f27bbf80516157f25a0808da5572bac7617c1c76cde7d5"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
