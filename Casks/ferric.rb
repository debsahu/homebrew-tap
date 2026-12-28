cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.26.0"
  sha256 arm:   "16540b14e39f8b6c9f99a1dea357c2fca7d4e38d6f6c502dd137a93063fcd47f",
         intel: "37d76d3e38ef1467ea37f5214d33945b35d1ff116b9bbf1616bbb27d4c1e089e"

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
