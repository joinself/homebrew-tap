class ZktfSdkAT00001154d2 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-01154d2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-01154d2.tar.gz"
    sha256 "289427a810655a488fd3f15d337c8df6a813282f5655b609af3e7de337f1d4ec"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-01154d2.tar.gz"
    sha256 "9f3ad664b2b44e36a52308b066b5ad70af028ea85f62fc2361f020d1e61d0711"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-01154d2.tar.gz"
    sha256 "951086523c6ba1ff22aa99cd89f9bca95ee74379278520f41dfae5d17164c02f"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
