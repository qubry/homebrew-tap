class Qmemory < Formula
  desc "Memória para IA, agentes e times: Markdown versionado, busca e MCP"
  homepage "https://qubry.dev"
  url "https://github.com/qubry/qmemory/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e0a9fdfe7f1f679a72da89847887d34a1d069a9c201377ee4b413195cae34961"
  license "MIT"
  head "https://github.com/qubry/qmemory.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qmemory --version")

    ENV["QMEMORY_HOME"] = testpath/".qmemory"
    system bin/"qmemory", "init"
    system bin/"qmemory", "remember", "O projeto usa pnpm, nunca npm", "--tag", "build"
    assert_match "pnpm", shell_output("#{bin}/qmemory recall pnpm")
  end
end
