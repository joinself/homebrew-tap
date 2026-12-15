class ZktfSdkAT000aedd18f < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-aedd18f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-aedd18f.tar.gz"
    sha256 "3813d7b77b97f452362a886b202e6b659a44bd31cd38a80572d27f9f917d5c4b"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-aedd18f.tar.gz"
    sha256 "8880c3075a89227d23c3d7615389eae5825a9f480ecdb924d07667cca502f19a"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-aedd18f.tar.gz"
    sha256 "73c68b8d654f6b6760a331b85920eabc6e3367b5f0194035fd16e40b3738787a"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
