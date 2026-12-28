cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.27.0"
  sha256 arm:   "b37ed72d3a19586d4c2ff945fd5a74f4ca839678c33991acbfae880e420e8cc7",
         intel: "3a05fcbf1f273dac174a332e32c946234f3d7fe5df2486865d4484a41cf75ec3"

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
