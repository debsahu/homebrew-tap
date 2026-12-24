cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.20.3"
  sha256 arm:   "fa3ffc38498768635113f26c5806d9a48e3cf9ead133faa7813be3a78760e01b",
         intel: "0998e3e4d325f1831608c31033dd2ffa8e2d1428b9700ef9bc7d085107870079"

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
