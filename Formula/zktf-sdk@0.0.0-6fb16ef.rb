class ZktfSdkAT0006fb16ef < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-6fb16ef"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-6fb16ef.tar.gz"
    sha256 "50c96a4cf8964ebd673916fe741fddc6c309da643e0efd0b9596a50d3a1e6546"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-6fb16ef.tar.gz"
    sha256 "eb7a187557669efd15cf152bbb4bac050fb09cd07745c35b31fd9219b57562db"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-6fb16ef.tar.gz"
    sha256 "7ab34ad46bd507161ce027044337a8e1746f08ac333a72f2ac33eae52079e683"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
