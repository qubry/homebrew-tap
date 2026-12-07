# Qubry Homebrew Tap

Fórmulas do Homebrew para os projetos de código aberto da [Qubry](https://qubry.dev).

```sh
brew install qubry/tap/qmemory
```

| Fórmula | O que é |
|---|---|
| [`qmemory`](Formula/qmemory.rb) | Memória para IA, agentes e times ([qubry/qmemory](https://github.com/qubry/qmemory)) |

Por enquanto as fórmulas compilam a partir do código-fonte, então o Homebrew instala o Rust
na primeira vez. Binários prontos virão depois.

## Nova versão do qmemory

1. Crie a tag `vX.Y.Z` em `qubry/qmemory` e dê push.
2. Em `Formula/qmemory.rb`, troque `url` e `sha256`:
   ```sh
   curl -sL https://github.com/qubry/qmemory/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
   ```
3. Teste: `brew install --build-from-source qubry/tap/qmemory && brew test qmemory && brew audit --strict qmemory`.
