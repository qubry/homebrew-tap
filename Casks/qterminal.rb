# Cask do QTerminal (#32), publicado em qubry/homebrew-tap/Casks/qterminal.rb (20/12/2026).
# Nova versão: rode scripts/make-dmg.sh, publique o .dmg em qubry/qterminal-releases (tag vX.Y.Z),
# troque version e sha256 aqui e copie este arquivo para o tap.
cask "qterminal" do
  version "0.3.5"
  sha256 "283ee3441a67103b3aecfe7839927229e0f852ec437e028b91ca3b773192ea7f"

  url "https://github.com/qubry/qterminal-releases/releases/download/v#{version}/QTerminal-#{version}.dmg",
      verified: "github.com/qubry/qterminal-releases/"
  name "QTerminal"
  desc "Terminal with command blocks, AI, SSH and remote files"
  homepage "https://qubry.dev/qterminal/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "QTerminal.app"

  zap trash: [
    "~/Library/Application Support/QTerminal",
    "~/Library/Caches/com.qubry.qterminal",
    "~/Library/Preferences/com.qubry.qterminal.plist",
    "~/Library/Saved Application State/com.qubry.qterminal.savedState",
  ]
end
