class ZktfSdkAT000bbf25cc < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-bbf25cc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-bbf25cc.tar.gz"
    sha256 "b26949f13b3804a7154c4cc0a00045f67a3c268df70e9824f8be504d8cf6e0d4"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-bbf25cc.tar.gz"
    sha256 "3b6f41bab1ad90d875bca4d1a06d8242c867a2635c00fb05171886b73dc7aff2"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-bbf25cc.tar.gz"
    sha256 "5200c066c45ebfd41c162ef66b60ba6c7ee48f823c3b5faea51b976453b9db28"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
