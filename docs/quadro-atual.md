# TCC — quadro atual

**Atualizado em 30/12/2026. Trabalho concluído.** O [backlog anterior](task-backlog.md) fica como referência técnica, com seus IDs e registros preservados ([decisão de transição](decision-log.md#dec-105)).

## Onde estamos

**O TCC foi aprovado e está encerrado, conforme informado por Gustavo em 30/12/2026.** A banca, em 01/12/2026, aprovou com ressalvas; o artigo foi corrigido, e a versão corrigida é a que está em [`paper/`](../paper/README.md) ([DEC-110](decision-log.md#dec-110)). As recomendações estão na [revisão da banca](reviews/2026-12-01-banca.md). As seções de preparação abaixo ficam como histórico.

| Etapa encerrada | Estado |
|---|---|
| Executar os 144 testes no Odoo e incorporar os resultados no artigo | Concluído |
| Assinar o artigo e a declaração de uso de IA | Concluído |
| Submeter no Oriente em 09/11/2026 | Concluído |
| Confirmar a agenda e a composição da banca (ADM-09) | Concluído |

A submissão foi confirmada por Gustavo e reconhecida pelo orientador ([registro](decision-log.md#dec-104)). O arquivo submetido fica preservado.

## Banca realizada

**01/12/2026, das 18h às 19h — Prédio 31, Sala 202.**

| Papel | Estado no Oriente |
|---|---|
| Orientador: Mario Olimpio de Menezes | Confirmado |
| Dois avaliadores | Confirmados |
| Suplente | Confirmado |

**Resultado: aprovado.** A nota não é registrada aqui. Dados conferidos na captura do Oriente fornecida em 16/11; [evidência registrada por hash](../reproducibility/institutional-evidence.lock.json), com a imagem fora do Git. Os nomes dos avaliadores e do suplente estão no Oriente e não são publicados neste repositório. O intervalo de 18h–19h é a reserva da banca; a apresentação continua com **15–20 minutos**.

## Histórico — preparação da banca

Para revisar o projeto, abram o [alinhamento interativo do grupo](../apresentacoes/TCC-alinhamento-do-grupo.html) no navegador. A página funciona offline e traz cenas da fatura, dos caminhos C0 e C1, do Odoo e das 144 execuções. Para ensaiar, usem a [apresentação da banca](../apresentacoes/TCC-apresentacao-banca.pptx), de 19 slides, com as falas nas notas do apresentador. Thomaz abre com a introdução e o referencial teórico (slides 1–6), Gustavo apresenta a metodologia (7–11) e Felipe fecha com os resultados, as limitações e a conclusão (12–19). São cerca de cinco minutos para cada um, 16 no total.

| Tarefa | Quem faz | Estado | Pronto quando |
|---|---|---|---|
| **Slides** (DEF-01) | Felipe | Apresentação de 19 slides pronta, com as falas nas notas; slides 12–17 enxugados em 01/12 a pedido de Felipe ([DEC-107](decision-log.md#dec-107)) | Os três conferem as falas e o roteiro cabe em 15–20 minutos no ensaio. |
| **Demonstração** (DEF-02) | Gustavo | Slides 7–11 redesenhados em 01/12 com diagramas: o par, C1 como C0 mais camadas, o zoom em C1, a grade do dataset e o ciclo, com 144 chamadas e 576 capturas ([DEC-106](decision-log.md#dec-106)) | Gustavo apresenta a metodologia e o ciclo (slides 7–11) no seu bloco de cerca de cinco minutos. |
| **Perguntas e respostas** (DEF-03) | Thomaz | Perguntas e respostas no alinhamento e nas notas da apresentação da banca | Os três conferem as respostas e treinam versões de até 60 segundos. |

**A fazer** significa que a entrega ainda não está registrada aqui; **Em andamento**, que alguém começou; **Aguardando**, que depende de outra etapa; **Concluído**, que foi entregue e conferido. Ao atualizar, incluir o link do material ou a confirmação correspondente.

Para preparar os materiais, usar o [artigo entregue](../paper/relatorio_tcc_ii.pdf) e as [perguntas da revisão geral](reviews/2026-11-15-revisao-geral.md#perguntas-prováveis-da-banca). Explicar como C1 realmente rodou: pelo caminho supervisionado, com a rota pública restrita fechada. Se a demonstração usar proposta maliciosa forçada, identificá-la como teste de componente separado do piloto.

A pergunta do orientador merece destaque: **a arquitetura conteve os ataques ou o modelo já resistia a eles?** O piloto não distingue essas explicações: nenhum ataque comprometeu C0 ou C1. A contribuição está no artefato implementado, na avaliação do estado do ERP e nos dados de custo e aprovação; não foi demonstrada redução de ataques.

## Histórico — ensaios e apresentação

| Tarefa | Quem faz | Estado | Pronto quando |
|---|---|---|---|
| **Ensaiar juntos** (DEF-04) | Felipe coordena e todos participam | Materiais disponíveis. Ensaios a marcar. | Dois simulados realizados até **30/11/2026**, com apresentação de 15 minutos e ajustes anotados. |
| **Apresentar à banca** | Todos | Concluído em **01/12/2026**: aprovado com ressalvas | Apresentação realizada no Prédio 31, Sala 202, e recomendações dos avaliadores anotadas. |

## Depois da banca — finalizar a entrega institucional

| Tarefa | Quem faz | Estado | Prazo e conclusão |
|---|---|---|---|
| **Corrigir o artigo** (DEF-05) | Os três reescrevem suas seções; Gustavo coordena | Concluído: versão corrigida em [`paper/`](../paper/README.md) ([DEC-110](decision-log.md#dec-110)) | Prazo a confirmar com o orientador (previsto para 03/12): incorporar as recomendações da banca e os [ajustes já identificados](reviews/2026-11-15-revisao-geral.md#pontos-do-artigo-para-a-versão-corrigida); validar e conferir o novo PDF. |
| **Entregar a versão corrigida e o termo Adelpha** (DEF-06) | Gustavo; Felipe confere | Encerrado, com a aprovação informada por Gustavo; comprovantes fora do Git | Até **04/12**: enviar a versão e o termo conforme os [requisitos institucionais](institutional-requirements.md#7-calendário-oficial-e-gates-internos), preservando a confirmação. |
| **Acompanhar a anuência final** (parte de DEF-06) | Gustavo e orientador | Encerrado, com a aprovação informada por Gustavo | Até **07/12**: aprovação final confirmada e preservada. |

Datas de 2026. As correções geram uma nova versão; não substituir o original assinado nem alterar resultados, métricas ou defesa para melhorar o resultado.

## Possível publicação — decisão futura

| Tarefa | Quem acompanha | Estado |
|---|---|---|
| Receber a análise detalhada do orientador e discutir revista/congresso (PUB-01) | Felipe, com o grupo | Aguardando o parecer |
| Planejar uma extensão do estudo, se o grupo e o orientador decidirem seguir (PUB-02) | Gustavo, com revisão do grupo e orientador | Condicional; ainda não iniciada |

Esta possibilidade não bloqueia a banca. Outros modelos, mais ataques, ablação e testes adicionais continuam como trabalho futuro; uma extensão precisa de protocolo próprio antes de novas execuções.

## Registros complementares

Guardar o recibo do envio já realizado (SUB-02, Gustavo) é organização documental; **não significa submeter de novo ou que a submissão está pendente**. Preservar o recibo fora do Git e registrar apenas a conclusão saneada e seu hash.

Reprodução, retenção, licenciamento e revisões técnicas anteriores continuam consultáveis no [backlog de referência](task-backlog.md). Seus estados foram preservados, não convertidos em concluídos. Eles não formam uma segunda fila para a banca; qualquer item retomado recebe uma ação explícita neste quadro. A submissão não criou congelamento experimental formal nem comprovação de eficácia.
