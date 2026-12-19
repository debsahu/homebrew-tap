cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.20.0"
  sha256 arm:   "2758ca3786e871bf4ec9e55f49d44d19b6b2b1ed1a801bbab4dcf984070eb411",
         intel: "218cf1fd9ff6d063de03fa78f6d5273376720b7937de0eaa9f60bea8f4d6c892"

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
