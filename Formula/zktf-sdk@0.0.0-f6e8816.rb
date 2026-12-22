class ZktfSdkAT000f6e8816 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-f6e8816"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-f6e8816.tar.gz"
    sha256 "58fac7bda1f76b6f4536643521fe7d226c52207135bf2f86f6ddb7dd7dfbd60c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-f6e8816.tar.gz"
    sha256 "c98d324ab76cbbaa5c2952346b9a57d97f0ac7e8d61b2163f1ef5bc6b219ee02"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-f6e8816.tar.gz"
    sha256 "0780d55064cfd15bb23d5fa8e7b7d19fdc6284936a3b15491602379fee5b90f4"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
