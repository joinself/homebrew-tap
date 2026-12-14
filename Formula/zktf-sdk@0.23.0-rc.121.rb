class ZktfSdkAT0230rc121 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.121"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.121.tar.gz"
    sha256 "eec74539ad71c3c6f3ff7fd06b716884e0b6cde3461818a366d7e34e3bb88c56"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.121.tar.gz"
    sha256 "daf603ed31022e94b0e7e09c524e4f1167473220323b67f56434317a4229cfa3"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.121.tar.gz"
    sha256 "0dafb6f2928898f84e71e9433a52550a2a743c44b68a22e6b73455bd9683024c"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
