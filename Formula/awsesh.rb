# typed: false
# frozen_string_literal: true

class Awsesh < Formula
  desc "AWS SSO session manager CLI"
  homepage "https://github.com/elva-labs/awsesh"
  license "MIT"
  version "1.6.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.1/awsesh-darwin-x64.zip"
      sha256 "33039c6ac4c0a483e6d09d55e7ae470e82e6a8ab2f9c78eb4b907dccd7e9296a"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.1/awsesh-darwin-arm64.zip"
      sha256 "81dc84045ef182dd01561156149e5c92b8a585e130f9af18242b57656a176051"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.1/awsesh-linux-x64.tar.gz"
      sha256 "22a7f904c0d1f740ca1638201e992becab740f605e4c5c5e3b8cefac5536bcc1"
      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.1/awsesh-linux-arm64.tar.gz"
      sha256 "1fff3bedbb448f69dd44dd9ae3c04e2ade93ef7346a263fff92e01d5771c5c91"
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
