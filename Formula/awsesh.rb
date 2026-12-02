# typed: false
# frozen_string_literal: true

class Awsesh < Formula
  desc "AWS SSO session manager CLI"
  homepage "https://github.com/elva-labs/awsesh"
  license "MIT"
  version "1.6.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.0/awsesh-darwin-x64.zip"
      sha256 "29bb16bb3a163e2314b01450e24c02377b81cc0ba596237f4de1572e5a30a43c"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.0/awsesh-darwin-arm64.zip"
      sha256 "b0271df4630bdeda9bbc47fc82ece1632a7e8b232887e18b2b1588d18f5cf3f5"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.0/awsesh-linux-x64.tar.gz"
      sha256 "904eaa4eea718d1846cc03f22fbf1dd8c29a79a1b051c579c59fe2ca158e0200"
      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.0/awsesh-linux-arm64.tar.gz"
      sha256 "e342a2423b6aeaa48222e06d7c37510da1ec23cbf1a54defa6bb4ca37fb3e7cd"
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
