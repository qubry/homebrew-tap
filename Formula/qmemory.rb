class Qmemory < Formula
  desc "Memória para IA, agentes e times: Markdown versionado, busca e MCP"
  homepage "https://qubry.dev"
  version "0.2.0"
  license "MIT"

  head do
    url "https://github.com/qubry/qmemory.git", branch: "main"
    depends_on "rust" => :build
  end

  # Binários prontos das Releases (checksums em SHA256SUMS de cada versão).
  on_macos do
    on_arm do
      url "https://github.com/qubry/qmemory/releases/download/v0.2.0/qmemory-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "0e13f8c6fe2127a15bc1e3dd5781e02faef1e1e95ab1b5c94dd02f59e41513c8"
    end
    on_intel do
      url "https://github.com/qubry/qmemory/releases/download/v0.2.0/qmemory-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "eaf243de8fcb7047a14af383351a73f5aa2272bc9b99818f69053e735398ba22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qubry/qmemory/releases/download/v0.2.0/qmemory-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af7eda2c7031a127c31338cefb89f9525a60351e25a20a6cb25729637d296660"
    end
    on_intel do
      url "https://github.com/qubry/qmemory/releases/download/v0.2.0/qmemory-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e957cba26cfa106097747229ff9efae0b24bba9130c97701722fab0ba5a6f8e"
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
