# typed: false
# frozen_string_literal: true

class ChordRemoteBeta < Formula
  desc "Chord on another machine: the daemon a desktop opens projects through"
  homepage "https://github.com/elva-labs/chord"
  version "1.0.0-beta.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-aarch64"
      sha256 "8cc04f3ec02e27854539650ca6452ae4a8ce4eabb9532c9121624bd1fd13d9b1"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-x86_64"
      sha256 "6521d247c64b36712c5a3cc7db196ce4c94863b60a060dd1b051227e762c5627"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-aarch64"
      sha256 "e71920a14f88e12a4dbeb0c5d995d0418739d1f9c75846edf5a2e2e7193aba5d"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-x86_64"
      sha256 "8f62caa67a5bd96bdfe51fae10805dba06fb398f074945b6dfa1d3fe504b3257"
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
