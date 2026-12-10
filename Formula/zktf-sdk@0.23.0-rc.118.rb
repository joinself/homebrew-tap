class ZktfSdkAT0230rc118 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.23.0-rc.118"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.23.0-rc.118.tar.gz"
    sha256 "04f38c90bbd1439b5e6990170649ffc408fb6231483926eabf805fc45befba35"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.23.0-rc.118.tar.gz"
    sha256 "2bcaeeb819495ec29c44d7fc0824330587fb0c159db5f23af29956897b762ff4"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.23.0-rc.118.tar.gz"
    sha256 "a105f31b1993a9b51662a56866db565ae7d2d93a28538133611ffc450c656429"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
