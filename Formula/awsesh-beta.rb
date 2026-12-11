# typed: false
# frozen_string_literal: true

class AwseshBeta < Formula
  desc "AWS SSO session manager CLI (beta)"
  homepage "https://github.com/elva-labs/awsesh"
  license "MIT"
  version "1.7.0-beta.3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.3/awsesh-darwin-x64-baseline.zip"
      sha256 "6f328f106305b9539def7d9efc3fb9e814a5ead7615a617e3462c2e9467eb10d"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.3/awsesh-darwin-arm64.zip"
      sha256 "47f7bc6e4d476334fcfd19511cfdee3a304093a7ba80bfd617a301950927fb23"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.3/awsesh-linux-x64-baseline.tar.gz"
      sha256 "6d33abb08bb43ae3626f9d8a580aeeed5a8b95ba87310a737da5f4706b9cdd67"
      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.3/awsesh-linux-arm64.tar.gz"
      sha256 "237d183d9b195e9cb91692780e250a2f3fb75ecf6f4f0ece12d3d07d64b70155"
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
