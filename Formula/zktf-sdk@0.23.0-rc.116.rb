class ZktfSdkAT0230rc116 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.116"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.116.tar.gz"
    sha256 "b8f2d5b1878e6782f9fc01f088ef6209afb064b4fe59a2344a48873f8d156d0a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.116.tar.gz"
    sha256 "8abe2825d39fba9b84b4ff301f79b07cd8e7fdffbcff1903195a94460e3ad80a"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.116.tar.gz"
    sha256 "1e0a500cbe677c4d00f0467be396de8fc51d089836f36afbfa2aa1e799edc8b3"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
