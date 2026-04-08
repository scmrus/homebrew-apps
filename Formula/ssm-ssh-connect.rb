# typed: false
# frozen_string_literal: true

class SsmSshConnect < Formula
  desc "SSH proxy command for keyless access to EC2 instances via AWS Session Manager"
  homepage "https://github.com/scmrus/ssm-ssh-connect"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/scmrus/ssm-ssh-connect/releases/download/v0.2.0/ssm-ssh-connect-darwin-amd64.tar.gz"
      sha256 "c7f336a5592fc8f781613f0078b2fc3433af7864300c88d7e4fe889af9b36009"
    end
    if Hardware::CPU.arm?
      url "https://github.com/scmrus/ssm-ssh-connect/releases/download/v0.2.0/ssm-ssh-connect-darwin-arm64.tar.gz"
      sha256 "29ca960b432a5e8936d483ea1dde2c1859d3e7aea55fa28e771cb875927c0661"
    end
  end

  def install
    bin.install "ssm-ssh-connect"
  end

  test do
    assert_match "ssm-ssh-connect", shell_output("#{bin}/ssm-ssh-connect --version 2>&1", 1)
  end
end
