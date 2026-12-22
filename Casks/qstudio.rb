cask "qstudio" do
  version "0.1.1"
  sha256 "158c7a98176e8f33837a2d6e30b4a0c9a2fa1c209034f9517a5372c42f17e3d6"

  url "https://qubry.dev/qstudio/QStudio-#{version}.dmg"
  name "QStudio"
  desc "Editor built for coding agents like Claude Code and Codex"
  homepage "https://qubry.dev/qstudio/"

  livecheck do
    url "https://qubry.dev/qstudio/versao.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "QStudio.app"

  zap trash: [
    "~/.qstudio",
    "~/.qstudio-shared",
    "~/Library/Application Support/QStudio",
    "~/Library/Caches/com.qubry.qstudio",
    "~/Library/Preferences/com.qubry.qstudio.plist",
    "~/Library/Saved Application State/com.qubry.qstudio.savedState",
  ]
end
