cask "awsesh-desktop" do
  version "1.6.1"
  sha256 "29c22f41168fb1745076974c8fbd60a7e50e20093d7ae86099cb0285ae721a18"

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
