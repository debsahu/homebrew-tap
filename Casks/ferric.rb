cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.2"
  sha256 arm:   "794c934d30ea58d691791094ca7f38bfdc56d17805a3370667324c9d3253885b",
         intel: "b5e96a02ea5eee0baee77d568cfddfb2f585c671ae6b7a40227ea8be1460613f"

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
