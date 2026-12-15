cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.19.4"
  sha256 arm:   "faf76ef8b10b4632e8cbd3341cad595305c5767c4140f915bff41c9d8e4825d4",
         intel: "3fdbecad99bc1eec1f1158999f06ac960e3d8069f7cf0ecf8a4db769d8cb67d4"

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
