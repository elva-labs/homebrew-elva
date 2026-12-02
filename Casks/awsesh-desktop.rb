cask "awsesh-desktop" do
  version "1.6.0"
  sha256 "b517a97911e89200c11cd5221536a98e11b04f857aad1e60f3bbd7ea6f2a68f9"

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
