cask "chord@beta" do
  version "1.0.0-beta.36"

  on_arm do
    sha256 "2a247a67c66d076ce57ca54e315b0e1b0220a1e88d42d84ee13f35b83849ac97"

    url "https://github.com/elva-labs/chord/releases/download/v#{version}/Chord_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "188b9a302381fb42cf135d82b919cb215cb18635adcbaae3af94f0629ec5f376"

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
