# typed: false
# frozen_string_literal: true

class ChordRemoteBeta < Formula
  desc "Chord on another machine: the daemon a desktop opens projects through"
  homepage "https://github.com/elva-labs/chord"
  version "1.0.0-beta.46"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-aarch64"
      sha256 "edba545696d0356b045e0c98132d54da60f605a21f1a24a6f9a84b22866c355e"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-x86_64"
      sha256 "2b91968a35aee4be9fe9b399ea1c086f396e5db788bf63761df84f10b4d2cb15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-aarch64"
      sha256 "7f5393ac2904fc46a0bbacc35bb2496641a539bdc80d00b112620a93612c8f45"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-x86_64"
      sha256 "14d3d86938c100feb1c4a2cb158f1f9638d68aa24817c587ef0dd982fdd71fb6"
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
