# typed: false
# frozen_string_literal: true

class AwseshBeta < Formula
  desc "AWS SSO session manager CLI (beta)"
  homepage "https://github.com/elva-labs/awsesh"
  license "MIT"
  version "1.7.0-beta.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.2/awsesh-darwin-x64-baseline.zip"
      sha256 "b3f72cba7889977cae3ae9ad26da73391b7f232e4c5f3b467be4c03c29bbd75b"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.2/awsesh-darwin-arm64.zip"
      sha256 "f0c4126fd62ee5246a9b35c5a8c498e45a9b0c22ddfe436d02ca92578f3885ab"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.2/awsesh-linux-x64-baseline.tar.gz"
      sha256 "c5f40242c67572c04de8e36fa071c0e0dceb4a8cb0ed9086723fdd0314ca4f69"
      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.2/awsesh-linux-arm64.tar.gz"
      sha256 "91c743c1a90629d58ebea1e439c399b6212b1bfbb15386610032fde880b53e2e"
      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
  end

  test do
    system "#{bin}/awsesh", "--version"
  end
end
