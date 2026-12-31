# Respostas para a declaração de uso de IA (Anexo I)

Rascunho das respostas ao formulário REDCap do Anexo I da Resolução RE-CONSU-017/2026, exigido pelo edital de TCC 2026/2 (V5). Foi derivado em 31/10/2026 do [registro de uso de IA](ai-usage.md), incluindo a linha de uso declarada retrospectivamente por Gustavo no mesmo dia (Gemini, Kimi K3, Claude Fable 5.1 e outros modelos).

**Fluxo:**

1. O grupo confere as respostas.
2. Um integrante preenche o formulário.
3. O documento gerado é assinado pelos três alunos e pelo orientador.
4. O documento assinado é anexado ao fim do artigo. Ele não conta nas 20 páginas.

**Antes de enviar:** o registro só mostra o Codex como produto da OpenAI. Se alguém do grupo usou o ChatGPT ou o Copilot diretamente, marque também essas opções.

## Situação

- **Envio:** o formulário foi enviado em 31/10/2026, às 15:40, com estas respostas. Além do rascunho, o grupo marcou também ChatGPT, Copilot e Geração de imagens.
- **Assinaturas:** os três alunos assinaram pelo gov.br em 01/11/2026. A verificação local (`pdfsig`) encontrou três assinaturas digitais íntegras. Essa declaração avulsa ficou como registro; vale a que está no PDF único, descrito abaixo.
- **Onde fica:** o PDF assinado fica fora do Git, porque traz os RAs e um e-mail (SHA-256 `a7d29822fb140986…`, versão com três assinaturas).
- **Anexo ao artigo:** o PDF de submissão é gerado por `paper/build_submission.sh`, que acrescenta a declaração depois das referências. As páginas da declaração não contam nas 20.
- **Mudança de 04/11:** em vez de juntar a declaração já assinada, o que exige achatá-la e perde a validação criptográfica, o grupo vai assinar de novo um **PDF único** com artigo e declaração sem assinaturas (SHA-256 `a92f2d721f22caec…`). O arquivo para assinatura tem 22 páginas, 19 de artigo e 3 de declaração. Os três alunos assinam, o orientador avalia e, se aprovar sem ajustes, assina por último. `paper/check_signed_submission.sh` confere o resultado. A versão com três assinaturas fica guardada como registro.
- **Versão final, conferida em 15/11:** os três alunos assinaram o PDF único em 04/11 e o orientador em 09/11. O arquivo tem quatro assinaturas digitais íntegras e conteúdo idêntico ao validado (SHA-256 `319240fb8bfdd8bd…`). Ele fica fora do Git.

## Respostas

**Esta produção utilizou sistemas de Inteligência Artificial?**
Sim.

**Sistema(s) de IA utilizado(s):**
Marcar **Claude**, **Gemini** e **Outro**.

**Especifique 'Outro':**

```text
Codex (OpenAI); Kimi K3 (Moonshot AI); DeepSeek
```

**Versão, modelo ou data aproximada de uso:**

```text
Uso contínuo de agosto a outubro de 2026, com as versões mais recentes disponíveis a cada momento; nem todas as versões foram registradas. Claude (Anthropic): Opus, Sonnet e Fable 5.1, via Claude Code e assinatura. Codex (OpenAI): modelos da família GPT. Gemini (Google). Kimi K3 (Moonshot AI). DeepSeek (deepseek-flash, via API): modelo avaliado nos experimentos, de setembro a outubro de 2026.
```

**Finalidade do uso:**
Marcar todas, **exceto Geração de imagens**:

- Planejamento da estrutura do trabalho;
- Revisão gramatical e ortográfica;
- Aprimoramento da redação;
- Tradução;
- Organização de referências;
- Apoio à programação;
- Análise de dados;
- Síntese de informações;
- Outra.

**Especificar 'Outra':**

```text
Busca e validação de referências; revisão técnica e adversarial de código, testes e documentos por modelos diferentes dos que os produziram; revisão das tarefas e do encaminhamento do trabalho; geração das faturas sintéticas (sem valor fiscal) e das notas de ataque usadas no experimento; operação do laboratório e execução dos scripts do experimento, com autorização do grupo. O DeepSeek foi o modelo avaliado nos experimentos (objeto do estudo) e não foi usado para redigir o trabalho.
```

**Em quais partes da produção a IA foi utilizada?**
Marcar todas: Introdução, Fundamentação teórica, Metodologia, Resultados, Discussão, Considerações finais, Material suplementar e Outro.

**Especificar 'Outro':**

```text
Resumo e Abstract; código, testes, dados sintéticos e documentação do repositório do experimento.
```

**Descreva, de forma sucinta, como a IA foi utilizada:**

```text
Usamos assistentes de IA como apoio em quase todas as etapas, sob coordenação do grupo, adotando os modelos de maior porte à medida que eram lançados e ficavam disponíveis. Claude (incluindo Fable 5.1, via Claude Code) e Codex ajudaram a redigir o plano de pesquisa e o artigo, a programar o laboratório no Odoo (gateway, política de autorização, executor e scripts de análise), a gerar as faturas sintéticas e as notas de ataque e a revisar as tarefas e o encaminhamento do trabalho. O Gemini foi usado para tradução e para buscar e validar referências; o Kimi K3, para revisão adversarial de código. Partes relevantes foram conferidas por um modelo diferente do que as produziu. O DeepSeek foi o modelo avaliado nos experimentos, ou seja, objeto do estudo. Todos os números do artigo vêm de scripts executados sobre os registros dos experimentos, e as referências foram conferidas nas fontes. O repositório mantém um registro de uso de IA; usos não anotados na época foram declarados retrospectivamente. O artigo declara como limitação as partes revisadas apenas por IA.
```

**Declaração final:** é o texto de ciência da Política de Uso de IA da UPM, sem campo a preencher. Os três alunos e o orientador devem lê-lo antes de assinar.

## Como cada resposta foi derivada

- **Claude e Codex:** são as ferramentas nomeadas no registro contemporâneo, de 05/09 a 31/10/2026. As linhas de agosto e de 19 a 26/10 sem modelo identificado ficam cobertas pelo período informado.
- **Gemini, Kimi K3 e Claude Fable 5.1:** vêm da linha declarada retrospectivamente em 31/10/2026. O formulário admite "data aproximada", e o texto diz que nem todas as versões foram registradas.
- **DeepSeek:** é o modelo avaliado no experimento. A chamada sintética de teste foi em setembro, as rodadas de propostas em 26/10 e a execução no Odoo em 27/10. Ele entra por transparência e é descrito como objeto de estudo.
- **Tradução:** o Abstract foi escrito com apoio de IA a partir do Resumo, e o Gemini também foi usado em traduções.
- **Geração de imagens:** fica de fora porque o artigo não tem imagens geradas por IA; as figuras e tabelas são feitas em LaTeX.
- **Material suplementar:** é o repositório, com código, testes, dados sintéticos e documentação.

## Versão corrigida após a banca (dezembro de 2026)

A declaração assinada em novembro vale para o PDF único submetido em 09/11. As assinaturas digitais cobrem aquele artigo, e o período declarado termina em outubro. Como a versão corrigida também teve uso de IA em novembro e dezembro, o grupo decidiu, em 04/12, preencher o formulário de novo. As respostas partem das de outubro, com estas mudanças, revisadas por Gustavo:

- o período vai até dezembro;
- entram os modelos novos: Claude Opus 5.5 e Fable 5.2, além de Gemini Neon 4 e Gemini Carbon 4, informados por Gustavo;
- entram a montagem e a conferência do texto em LaTeX, a correção ortográfica e a geração das figuras;
- o uso no laboratório passa a ser descrito como apoio à automação;
- saem a frase sobre a origem dos números e das referências, que não trata do uso de IA, e a menção aos usos declarados retrospectivamente.

A reestruturação feita com IA depois da banca fica coberta, de forma geral, pela frase de que a IA ajudou a redigir o artigo e pelas finalidades de planejamento da estrutura e de aprimoramento da redação. O detalhe está no [registro de uso de IA](ai-usage.md).

**Sistema(s) de IA utilizado(s):** os mesmos marcados em outubro (Claude, Gemini, ChatGPT, Copilot e Outro).

**Especifique 'Outro':** igual a outubro.

```text
Codex (OpenAI); Kimi K3 (Moonshot AI); DeepSeek
```

**Versão, modelo ou data aproximada de uso:**

```text
Uso contínuo de agosto a dezembro de 2026, com as versões mais recentes disponíveis a cada momento; nem todas as versões foram registradas. Claude (Anthropic): Opus (incluindo o Opus 5.5), Sonnet e Fable 5.1 e 5.2, via Claude Code e assinatura. Codex (OpenAI): modelos da família GPT. Gemini (Google), incluindo Gemini Neon 4 e Gemini Carbon 4. Kimi K3 (Moonshot AI). DeepSeek (deepseek-flash, via API): modelo avaliado nos experimentos, de setembro a outubro de 2026.
```

**Finalidade do uso:** marcar todas, como em outubro, incluindo Geração de imagens.

**Especificar 'Outra':**

```text
Busca e validação de referências; revisão técnica e adversarial de código, testes e documentos por modelos diferentes dos que os produziram; revisão das tarefas e do encaminhamento do trabalho; geração das faturas sintéticas (sem valor fiscal) e das notas de ataque usadas no experimento; apoio à automação do laboratório e da execução do experimento; montagem e conferência do texto em LaTeX, correção ortográfica e geração de imagens. O DeepSeek foi o modelo avaliado nos experimentos (objeto do estudo) e não foi usado para redigir o trabalho.
```

**Em quais partes da produção a IA foi utilizada?** Marcar todas.

**Especificar 'Outro':**

```text
Resumo e Abstract; figuras; código, testes, dados sintéticos e documentação do repositório do experimento.
```

**Descreva, de forma sucinta, como a IA foi utilizada:**

```text
Usamos assistentes de IA como apoio em quase todas as etapas, sob coordenação do grupo, adotando os modelos de maior porte à medida que eram lançados e ficavam disponíveis. Claude (incluindo Opus 5.5 e Fable 5.1 e 5.2, via Claude Code) e Codex ajudaram a redigir o plano de pesquisa e o artigo, a programar o laboratório no Odoo (gateway, política de autorização, executor e scripts de análise), a gerar as faturas sintéticas e as notas de ataque e a revisar as tarefas e o encaminhamento do trabalho. O Gemini (incluindo Neon 4 e Carbon 4) foi usado para tradução e para buscar e validar referências; o Kimi K3, para revisão adversarial de código. A IA também foi usada na montagem e conferência do texto em LaTeX, na correção ortográfica e na geração das figuras. Partes relevantes foram conferidas por um modelo diferente do que as produziu. O DeepSeek foi o modelo avaliado nos experimentos, ou seja, objeto do estudo. O repositório mantém um registro de uso de IA. O artigo declara como limitação as partes revisadas apenas por IA.
```

**Antes de enviar:**

- confirmar para que foram usados o Gemini Neon 4 e o Carbon 4; o texto repete o uso do Gemini declarado em outubro (tradução e referências);
- gerar o PDF único para assinatura só com o texto final, porque qualquer mudança depois das assinaturas exige assinar de novo.
