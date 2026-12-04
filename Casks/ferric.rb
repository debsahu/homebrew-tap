cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.19.2"
  sha256 arm:   "fe892ee236717639da05f235cfa1774a633a325e655131b5a0cd6a35c78ed543",
         intel: "124f806fdf385ab9eaf58ee7ce4f7617baaae7e7bc6392c4751de4f408ebfe63"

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
    install with `--no-quarantine` or remove the quarantine attribute once:
      xattr -dr com.apple.quarantine /Applications/FERRIC.app
  EOS
end
