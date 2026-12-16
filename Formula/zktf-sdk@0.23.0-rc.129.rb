class ZktfSdkAT0230rc129 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.129"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.129.tar.gz"
    sha256 "0b3e557dfa105a91f0d66e9a4df8b4f2066d3d2f4b2a0f17d14b4b8f208375e2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.129.tar.gz"
    sha256 "ba20a152e74fce6b0202eaee4434fee8993e17baf2e574e75a56a86e2be8e8c8"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.129.tar.gz"
    sha256 "3c731aa4b12055a2a26820ef6b3828caa539bd6945aee7ba28c28dce76f81d4f"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
