cask "awsesh-desktop" do
  version "1.6.2"
  sha256 "f46d0725ea3bf37bee785e36ead353fe4954edf360e57ee55eec99e4ca04276f"

  url "https://github.com/elva-labs/awsesh/releases/download/v#{version}/awsesh-desktop-darwin-arm64.zip"
  name "Sesh"
  desc "AWS SSO session manager"
  homepage "https://github.com/elva-labs/awsesh"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Sesh.app"
end
