# typed: false
# frozen_string_literal: true

class Awsesh < Formula
  desc "AWS SSO session manager CLI"
  homepage "https://github.com/elva-labs/awsesh"
  license "MIT"
  version "1.6.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.2/awsesh-darwin-x64.zip"
      sha256 "f9ce06c0dc73c468004d9dbd88fe53646f478afdc3eb90320c35bc4c942a346c"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.2/awsesh-darwin-arm64.zip"
      sha256 "3d6a6aa10f98f86df40b527a6463a04e46d20b900ffd744b3193fe1552e0dfbf"

      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.2/awsesh-linux-x64.tar.gz"
      sha256 "c0b196af9a340dfef1d26e7f0b36eb912dfb7bdd5e8a8ec66dfacaac4dd15fba"
      def install
        bin.install "awsesh"
        bin.install_symlink "awsesh" => "sesh"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/elva-labs/awsesh/releases/download/v1.6.2/awsesh-linux-arm64.tar.gz"
      sha256 "b8da980f2b73993579145fc2d57d5eebac8a907648fc20ae12f50e8068db0597"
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
