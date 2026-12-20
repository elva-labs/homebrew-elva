# typed: false
# frozen_string_literal: true

class ChordRemoteBeta < Formula
  desc "Chord on another machine: the daemon a desktop opens projects through"
  homepage "https://github.com/elva-labs/chord"
  version "1.0.0-beta.33"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-aarch64"
      sha256 "9c85826ad4ab1d7782533758375e6db264582ff0922636a2ec82a5b823bc9d07"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-darwin-x86_64"
      sha256 "bd5f6193b946dac8fae6f9ebd0cd783bbc650989dfccfca0bdf1f44746769a73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-aarch64"
      sha256 "11986945003ca66e6f64207a121a14213b937b34c34cac2d9c97d1a2d323a200"
    end
    on_intel do
      url "https://github.com/elva-labs/chord/releases/download/v#{version}/chord-remote-linux-x86_64"
      sha256 "83fbc7d91d8c356579d6b5f0cdfc87cbe3b78b0b4e7e653b9fb8216c7765021c"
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
