# Rascunho da versão corrigida

Rascunho reestruturado após a banca de 01/12/2026 ([DEC-108](../../docs/decision-log.md#dec-108)). Foi preparado com auxílio de IA para servir de estrutura: **o grupo reescreve cada seção com linguagem própria** antes da entrega. A [revisão da banca](../../docs/reviews/2026-12-01-banca.md) lista as recomendações e onde cada uma está no rascunho.

- `main.tex`: igual ao do artigo submetido, com palavras-chave revistas e a caixa de rascunho ligada (`\workingdrafttrue`; trocar por `\workingdraftfalse` só na versão final);
- `sections/`: Resumo, Abstract e Seções 1 a 5;
- `figuras/`: as quatro figuras em PNG, a fonte `figuras-artigo.html` e `render_figuras.cjs`, que regera os PNGs (Node com Playwright);
- `build.ps1` e `build.sh`: compilam fora da árvore do Git e copiam o PDF para `rascunho.pdf`.

A bibliografia e o cabeçalho institucional são os de `paper/` (`../referencias.bib` e `../assets/`). Os números dos resultados são os do artigo submetido; não mudar dados, métricas ou resultados ao reescrever.
