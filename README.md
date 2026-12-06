# Ikemen GO — Editor de Seleção Independente

Editor local, sem dependências externas, para editar o ficheiro `select_layout.lua`.

## Abrir

1. Descarrega `independent-editor.html`.
2. Abre o ficheiro no Chrome, Edge ou Firefox.
3. Importa `external/script/select_layout.lua` do fork `mahoe332/Ikemen-GO-Edit`, branch `feature/independent-universe-grid-current`.
4. Edita universos, slots e parâmetros visuais.
5. Clica em **Exportar Lua** e substitui o ficheiro importado pela versão exportada.

Também existe um `index.html` de entrada que redireciona para o editor. A publicação em GitHub Pages depende de a funcionalidade Pages estar ativada nas definições do repositório.

## Universos independentes

Cada universo tem os seus próprios:
- número de colunas;
- número de linhas;
- quantidade de slots;
- nome;
- espaçamento após o universo;
- alinhamento e deslocamento X/Y.

Os slots podem ser adicionados, removidos, associados a um ficheiro `.def` e trocados de posição.

## Segurança do ficheiro

O editor substitui apenas a tabela `local layout = { ... }`. As funções Lua que vêm depois dessa tabela são mantidas. Os campos desconhecidos também são preservados na importação/exportação.

As escalas protegidas `slotPortrait.scale` e `elements.characterSprite.scale` não têm controlos de edição e são mantidas como estão no ficheiro importado.

## Motor

A implementação correspondente está na branch:

`feature/independent-universe-grid-current`

Ficheiros alterados:
- `external/script/select_layout.lua`
- `external/script/start.lua`

O motor mantém uma matriz retangular interna para compatibilidade, mas cada universo usa as suas próprias colunas, linhas e quantidade de slots. As células de preenchimento entre universos são marcadas como ignoradas para desenho e navegação.

A branch parte do commit de referência aceite `cc61ef565432a4810c45dd0edacf529fcba5485d` e já inclui a configuração visual atual do editor. A alteração ainda precisa de compilação e teste dentro do jogo; a validação estática e o teste de importação/exportação do editor não substituem esse teste.
