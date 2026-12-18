class Qmemory < Formula
  desc "Memória para IA, agentes e times: Markdown versionado, busca e MCP"
  homepage "https://qubry.dev"
  license "MIT"

  head do
    url "https://github.com/qubry/qmemory.git", branch: "main"
    depends_on "rust" => :build
  end

  # Binários prontos das Releases (checksums em SHA256SUMS de cada versão).
  on_macos do
    on_arm do
      url "https://github.com/qubry/qmemory/releases/download/v0.3.0/qmemory-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "f700e3336cfe5c52a6cb5e627f3534ab4f88e4b5c03c60bb592d327b359f11f6"
    end
    on_intel do
      url "https://github.com/qubry/qmemory/releases/download/v0.3.0/qmemory-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "7545481f186df0d50e1e19d4d1cae9e722a56097f2d3232343a7644ec64d921d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qubry/qmemory/releases/download/v0.3.0/qmemory-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9bfd6beccdae2dcf1a45b23bfa1923cfe7f07922e699bd3328440bf1c6264855"
    end
    on_intel do
      url "https://github.com/qubry/qmemory/releases/download/v0.3.0/qmemory-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52ff204011472fa6dc3c8a803687336d8bee0e7ac16592c9b26a653224b6f090"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "qmemory"
      doc.install "MANUAL.md", "CHANGELOG.md"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qmemory --version") unless build.head?

    ENV["QMEMORY_HOME"] = testpath/".qmemory"
    system bin/"qmemory", "init"
    system bin/"qmemory", "remember", "O projeto usa pnpm, nunca npm", "--tag", "build"
    assert_match "pnpm", shell_output("#{bin}/qmemory recall pnpm")
  end
end
