cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.0"
  sha256 arm:   "1ace13b9c97fea7d7e88c11d31912f4efed476abcf51eed43258c39c01f097f8",
         intel: "a6df94f4886b90a096ec1e5a4bd0ba74ad1580ce73f3bc982c6404b9703916ed"

  url "https://github.com/debsahu/ferric/releases/download/v#{version}/ferric-v#{version}-macos-#{arch}.dmg"
  name "FERRIC"
  desc "Open-source Rust + WebGPU NMR resonance assignment, dynamics & chemometrics workbench"
  homepage "https://debsahu.github.io/ferric/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "FERRIC.app"
  binary "#{appdir}/FERRIC.app/Contents/MacOS/ferric"

  caveats <<~EOS
    FERRIC.app is ad-hoc signed (not Apple-notarized). If macOS Gatekeeper blocks first launch,
    remove the quarantine attribute once:
      xattr -dr com.apple.quarantine /Applications/FERRIC.app
  EOS
end
