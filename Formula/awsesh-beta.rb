# typed: false
# frozen_string_literal: true

class AwseshBeta < Formula
  desc "AWS SSO session manager CLI (beta)"
  homepage "https://github.com/elva-labs/awsesh"
  license "MIT"
  version "1.7.0-beta.4"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.4/awsesh-darwin-x64-baseline.zip"
      sha256 "e345743ff85602e58fc9544c07620fd9067240ba1628da719253d5e31f4aa3b7"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.4/awsesh-darwin-arm64.zip"
      sha256 "867ba37a6708be31f61f5c45894d902cbdae15a91ffba7ed16c4ce2ada41e935"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.4/awsesh-linux-x64-baseline.tar.gz"
      sha256 "884a10a2028695d37aa636213184526190ab5a7e8e83f523f10bd0a2e5461c92"
      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.7.0-beta.4/awsesh-linux-arm64.tar.gz"
      sha256 "ecdbf45a0cb45f3086fa1ec953329392ec321cbc11230e8f0f7d73182b690f9f"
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
