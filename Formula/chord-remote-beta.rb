# typed: false
# frozen_string_literal: true

class ChordRemoteBeta < Formula
  desc "Chord on another machine: the daemon a desktop opens projects through"
  homepage "https://github.com/elva-labs/chord"
  version "1.0.0-beta.48"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-aarch64"
      sha256 "618cc31be8d8460106e86cde826d4cebc267bcf7bc6bdd0847a5a788125ee9ac"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-x86_64"
      sha256 "70e943cf531b6d1caac24f78e3aa7cf134f198522996230b8adaa8f9066df838"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-aarch64"
      sha256 "0f2c47e7bdd59e03f2af017983c8884056f6503bb753b4b268c5d7aa5a30bfb9"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-x86_64"
      sha256 "850313f40d09f0442dfd06bb1238f8b954bccdf22beb4937b3f60600c9b81ce0"
    end
  end

  conflicts_with "elva-labs/elva/chord-remote", because: "both install chord-remote"

  def install
    binary = Dir["chord-remote-*"].first
    bin.install binary => "chord-remote"
    chmod 0755, bin/"chord-remote"
  end

  def caveats
    <<~EOS
      Sign this machine in to your Chord account to open it from a desktop:
        chord-remote sign-in
      Where the daemon ran here under its earlier name, agent-workbench-remote,
      run this once to move over what it kept:
        chord-remote migrate
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/chord-remote version").strip
  end
end
