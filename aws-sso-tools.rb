# typed: false
# frozen_string_literal: true

# This file is generated automatically. DO NOT EDIT.
class AwsSsoTools < Formula
  desc "QoL improvements for engineers using AWS SSO"
  homepage "https://github.com/nathforge/aws-sso-tools"
  version "0.7.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nathforge/aws-sso-tools/releases/download/v0.7.1/aws-sso-tools_darwin_arm64.tar.gz"
      sha256 "3fbd8916c48dc4e8767d35287848228176295617666c4e5ec4860d4c0e9d083d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nathforge/aws-sso-tools/releases/download/v0.7.1/aws-sso-tools_darwin_amd64.tar.gz"
      sha256 "d58cfa674e5497e14605d86a3a973e856a2a8f10de1c4cc357df736937b0e272"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nathforge/aws-sso-tools/releases/download/v0.7.1/aws-sso-tools_linux_arm64.tar.gz"
      sha256 "90021c14c645be1ebe8929a58f9533cf67ca32e17b927cc5d9c61fa3a97c8411"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nathforge/aws-sso-tools/releases/download/v0.7.1/aws-sso-tools_linux_amd64.tar.gz"
      sha256 "99f7a70acc91b32ad2fafbd887da7228317dfdc084676f20a42b88896b216a8c"
    end
  end

  def install
    bin.install "docker-credential-sso-ecr-login"
    bin.install "aws-sso-should-login"
    bin.install "aws-sso-maybe-login"
    bin.install "aws-sso-login-showing-code"
    bin.install "aws-sso-show-code"
    bin.install "aws-sso-run"
  end
end
