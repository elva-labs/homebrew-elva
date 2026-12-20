cask "chord@beta" do
  version "1.0.0-beta.32"

  on_arm do
    sha256 "0852d0912da7ffda8f1eb0335af37ee5d4727f66a52fd3c190ce03f71d449880"

    url "https://github.com/elva-labs/chord/releases/download/v#{version}/Chord_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "a7d956adab635fa7f05a1a01bd254e183edf2765a6d0af7da8104869b5f5775c"

    url "https://github.com/elva-labs/chord/releases/download/v#{version}/Chord_#{version}_x64.dmg"
  end

  name "Chord"
  desc "Desktop for terminal coding agents: sessions, live changes, remote projects"
  homepage "https://github.com/elva-labs/chord"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9a-z.]+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  conflicts_with cask: ["chord", "agent-workbench"]
  depends_on macos: :ventura

  app "Chord.app"
  binary "#{appdir}/Chord.app/Contents/Resources/bin/chord"
  binary "#{appdir}/Chord.app/Contents/Resources/bin/chord", target: "awb" # the helper's earlier name

  zap trash: [
    "~/Library/Application Support/com.elva-labs.agent-workbench",
    "~/Library/Caches/com.elva-labs.agent-workbench",
    "~/Library/Preferences/com.elva-labs.agent-workbench.plist",
    "~/Library/WebKit/com.elva-labs.agent-workbench",
    "~/Library/Application Support/com.elvalabs.chord",
    "~/Library/Caches/com.elvalabs.chord",
    "~/Library/Preferences/com.elvalabs.chord.plist",
    "~/Library/WebKit/com.elvalabs.chord",
  ]
end
