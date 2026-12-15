class ZktfSdkAT0006704503 < Formula
  desc "ZKTF SDK"
  homepage "https://www.joinself.com/"
  version "0.0.0-6704503"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-apple-darwin-0.0.0-6704503.tar.gz"
    sha256 "5d37acd295e8eae6f8e32d87e6d568b73b3e8baa3865736d70ffee71a33e4766"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-x86_64-unknown-linux-gnu-0.0.0-6704503.tar.gz"
    sha256 "201feee3c0ab451096c10ac0ca06e7e75fe59e0ba477329cb56a9cce7c806a03"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://download.joinself.com/zktf-sdk/zktf-sdk-aarch64-unknown-linux-gnu-0.0.0-6704503.tar.gz"
    sha256 "9f91602750f4f392f1dc4235d595603f7f8cfdaf9f2eaf89ab3006b68bf5d299"
  end

  def install
    lib.install "libzktf_sdk.a"
    include.install "zktf-sdk.h"
  end
end
