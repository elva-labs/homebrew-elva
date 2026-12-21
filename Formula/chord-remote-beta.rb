# typed: false
# frozen_string_literal: true

class ChordRemoteBeta < Formula
  desc "Chord on another machine: the daemon a desktop opens projects through"
  homepage "https://github.com/elva-labs/chord"
  version "1.0.0-beta.34"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-aarch64"
      sha256 "612f752fb76412cf98776d65dd9f5fcf9c9d2be7215617a1ebebff1e32bd4415"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-x86_64"
      sha256 "a15231910027b83744a3b401c2fd9b5ae704cb54ddc560515e63601dba72d768"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-aarch64"
      sha256 "f26f07eb6eb9ba56fa730f00936adef4b7defa459c972b260f5c082974bd9d76"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-x86_64"
      sha256 "fe601e7f1bceb862034c3c0c0870fed7eacdbe7357a2f2622043765f7043f429"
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
