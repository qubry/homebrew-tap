# Qubry Homebrew Tap

Fórmulas e casks do Homebrew da [Qubry](https://qubry.dev).

```sh
brew install qubry/tap/qmemory
brew trust --cask qubry/tap/qstudio   # uma vez: o Homebrew pede para casks de taps de fora
brew install --cask qubry/tap/qstudio
```

| Fórmula | O que é |
|---|---|
| [`qmemory`](Formula/qmemory.rb) | Memória para IA, agentes e times ([qubry/qmemory](https://github.com/qubry/qmemory)) |

| Cask | O que é |
|---|---|
| [`qstudio`](Casks/qstudio.rb) | Editor feito para agentes, com Claude Code e Codex ([download](https://qubry.dev/qstudio/)) |

O qmemory instala o binário pronto das Releases (sem compilar). `brew install --HEAD` compila do
`main` com o Rust.

## Nova versão do qmemory

1. Suba a versão no `Cargo.toml` do `qubry/qmemory`, crie a tag `vX.Y.Z` e dê push. O workflow
   *Release* publica os binários (macOS arm64/x86_64, Linux x86_64/arm64) e o `SHA256SUMS`.
2. Em `Formula/qmemory.rb`, troque as quatro `url` e os `sha256` pelos do `SHA256SUMS`:
   ```sh
   gh release download vX.Y.Z -R qubry/qmemory -p SHA256SUMS -O -
   ```
3. Teste: `brew update && brew upgrade qubry/tap/qmemory && brew test qmemory && brew audit --strict qmemory`.

## Nova versão do QStudio

1. No repositório do QStudio, gere o `.dmg` assinado e notarizado: `pnpm run gulp vscode-darwin-arm64-min` e depois `product/scripts/make-dmg.sh` (mostra o SHA-256).
2. Copie o `.dmg` para `qstudio/` do site (`~/Devs/www/qubry`), atualize `qstudio/versao.json` e suba os dois por SFTP (o repositório `qubry/qubry-releases` é privado desde 12/2026).
3. Em `Casks/qstudio.rb`, troque `version` e `sha256`.
4. Teste: `brew update && brew audit --cask --online qubry/tap/qstudio && brew upgrade --cask qstudio`.
