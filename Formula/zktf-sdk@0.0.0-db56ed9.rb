class ZktfSdkAT000db56ed9 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-db56ed9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-db56ed9.tar.gz"
    sha256 "d3c1f7d7149fb4f30a889379b67d0957296b7ef6886baa0542b8c4645635bd49"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-db56ed9.tar.gz"
    sha256 "7e2eda7cf0491eb71fd88e2666ed9871109f57dbdf580d285086b414aaeea36b"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-db56ed9.tar.gz"
    sha256 "4aa26403a47860a59a4cbf52a2fa5d8365c8791b4db511947b577838bbdc8cf5"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
