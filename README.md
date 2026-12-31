# JSON Explorer · Blood

Aplicativo desktop experimental para abrir, validar, pesquisar e comparar documentos JSON localmente. Implementado em **Blood 0.0.28**, com a interface nativa `ui` da própria linguagem. Não usa Electron, servidor HTTP ou JavaScript.

## Funcionalidades

- Visualização formatada e busca textual sem distinguir maiúsculas/minúsculas.
- Paginação de 100 linhas: a busca percorre todo o documento.
- Comparação lado a lado de dois documentos, com marcação das linhas diferentes e filtro exclusivo de diferenças.
- Exemplo integrado quando iniciado sem parâmetros; arquivos de exemplo adicionais em `examples/`.
- Somente leitura; não sobrescreve, transmite nem armazena o JSON externamente.

## Executar no Mac Apple Silicon

Requer macOS 15+, Xcode Command Line Tools 16.3+ e Blood 0.0.28. O instalador abaixo baixa o artefato oficial e confere o SHA-256 antes de extrair; não usa instalação global.

```bash
git clone https://github.com/leoportogtr86/blood-json-explorer.git
cd blood-json-explorer
bash scripts/install-blood.sh "$PWD/.toolchain"
export PATH="$PWD/.toolchain:$PATH"
blood pkg fetch
blood check
blood test json_explorer_core
blood run blood_json_explorer.main -- examples/a.json examples/b.json
```

Para abrir um único JSON: `blood run blood_json_explorer.main -- caminho.json`. Para trocar o arquivo, feche e execute com o novo caminho. Sem argumentos o app abre um exemplo embutido.

Criar executável:
```bash
mkdir -p build
blood build blood_json_explorer.main -o build/json-explorer
./build/json-explorer examples/a.json examples/b.json
```

No Linux, a GUI exige Clang 19+, Vulkan, wgpu-native v29 e bibliotecas de desenvolvimento descritas no [guia oficial da UI](https://github.com/anomalyco/blood/blob/v0.0.28/pkg/ui/README.md). O núcleo pode ser testado sem GUI. Windows não foi validado.

## Arquitetura

| Módulo | Responsabilidade |
|---|---|
| `engine/core.blood` | Leitura limitada, validação/formatação JSON, busca, comparação e paginação, com testes |
| `desktop/main.blood` | Estado da janela, controles, renderização e interação |
| `workspace.blood` | Organização em dois pacotes e versão do compilador |
| `package.lock` | Dependências de UI fixadas no release |

A leitura usa `needs { std.sys.Fs }`; o mecanismo é testado com `MemFs`, sem arquivos reais. A UI envia mensagens de busca e navegação para a atualização de estado, mantendo o motor independente.

## Limites e segurança

MVP de estudo: até 8 MiB por entrada, saída formatada até 16 MiB; arquivos precisam ser regulares, UTF-8 e sem symlink final. Linhas longas aparecem como trechos de até 360 bytes, respeitando caracteres UTF-8; a busca usa o texto completo. Comparação por posição das linhas formatadas, não igualdade semântica de objetos: reordenar chaves pode aparecer como diferença e uma inserção pode deslocar linhas posteriores. Não há seletor nativo de arquivos ou edição nesta versão.

Blood ainda é pré-alfa e o verificador de ownership tem lacunas conhecidas; use dados fictícios/não sensíveis. Consulte [release 0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28). O projeto não usa criptografia/TLS, rede ou credenciais.

## Validação

```bash
blood check
blood lint
blood test json_explorer_core
```

Em Linux x86-64, a verificação e o lint passaram e os nove testes do motor passaram. A ligação nativa da UI no ambiente local foi bloqueada pela política de includes do próprio Blood ao usar um Clang extraído em diretório temporário. O workflow CI verifica o motor em Linux e macOS e tenta produzir executável para Apple Silicon. Uma janela real no Mac ainda precisa ser validada; não confunda verificação de tipos com teste visual completo.

Licença MIT. Dependência Blood/UI sob licença MIT; consulte os avisos de terceiros do projeto original.
