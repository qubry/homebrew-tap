# Qubry Homebrew Tap

Fórmulas do Homebrew para os projetos de código aberto da [Qubry](https://qubry.dev).

```sh
brew install qubry/tap/qmemory
```

| Fórmula | O que é |
|---|---|
| [`qmemory`](Formula/qmemory.rb) | Memória para IA, agentes e times ([qubry/qmemory](https://github.com/qubry/qmemory)) |

O qmemory instala o binário pronto das Releases (sem compilar). `brew install --HEAD` compila do
`main` com o Rust.

## Nova versão do qmemory

1. Suba a versão no `Cargo.toml` do `qubry/qmemory`, crie a tag `vX.Y.Z` e dê push. O workflow
   *Release* publica os binários (macOS arm64/x86_64, Linux x86_64/arm64) e o `SHA256SUMS`.
2. Em `Formula/qmemory.rb`, troque `version`, as quatro `url` e os `sha256` pelos do `SHA256SUMS`:
   ```sh
   gh release download vX.Y.Z -R qubry/qmemory -p SHA256SUMS -O -
   ```
3. Teste: `brew update && brew upgrade qubry/tap/qmemory && brew test qmemory && brew audit --strict qmemory`.
