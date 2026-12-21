cask "qstudio" do
  version "0.1.0"
  sha256 "4a49f9d1f924c74bf3a9056d6af27cdda2eef6af3e6eab5d138b1f1ee427b5c0"

  url "https://github.com/qubry/qubry-releases/releases/download/v#{version}/QStudio-#{version}.dmg",
      verified: "github.com/qubry/qubry-releases/"
  name "QStudio"
  desc "Editor built for coding agents like Claude Code and Codex"
  homepage "https://qubry.dev/qstudio/"

  livecheck do
    url :url
    strategy :github_latest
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
