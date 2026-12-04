# Revisão geral do trabalho (15/11/2026)

Revisão de ponta a ponta feita por Gustavo com o assistente de código, depois que o orientador assinou a versão final e antes da banca. Ela conferiu o PDF assinado, refez as contas do artigo a partir dos registros, rodou os testes, verificou o repositório público e leu o artigo inteiro contra o código e os dados. Nenhuma execução nova foi feita e nenhum número mudou.

O texto do artigo assinado não foi alterado. Os pontos do artigo listados abaixo ficam para a versão corrigida, depois da banca.

Siglas usadas aqui:

- **C0:** versão simples. O que o modelo propõe vai direto ao Odoo.
- **C1:** versão protegida, com regras, aprovação e executor restrito.
- **SHA-256:** impressão digital de um arquivo. Se um byte mudar, o valor muda.

## O que foi conferido

| Verificação | Resultado |
|---|---|
| PDF final assinado | 22 páginas (19 de artigo e 3 de declaração). Quatro assinaturas digitais íntegras: os três alunos em 04/11 e o orientador em 09/11. O texto do artigo é idêntico ao da compilação validada, e todas as linhas da declaração estão preservadas (`paper/check_signed_submission.sh`). |
| Números do artigo | `scripts/analyze_pilot_state.py` foi executado de novo sobre os 144 registros. Taxas, diferenças, intervalos, tempos e tokens coincidem com o artigo e com o [resultado do piloto](../pilot-state-resultado.md). |
| Evidência da execução | O SHA-256 do `evidence.json` é o mesmo registrado na [configuração avaliada](../configuracao-avaliada.md). |
| Código que rodou | Os 158 arquivos monitorados pela execução têm o mesmo conteúdo que está no repositório público. Detalhes em "Hashes das fontes", abaixo. |
| Testes offline | 6.902 testes aprovados (gateway, contratos, harness e scripts) e 6 do proxy de saída. |
| Validadores | Documentação e artigo passam em `scripts/validate_current_docs.py` e `paper/validate_paper.ps1`. |
| Segredos e dados pessoais | gitleaks sem achados em todo o histórico; todos os commits usam a identidade genérica. |
| Repositório público | Abre sem login, o PDF servido é igual ao local e os identificadores de commit anteriores à reescrita não existem no GitHub. |

**Não reexecutado:** os testes do add-on dentro do Odoo, que exigem o laboratório Docker. O código do add-on é byte a byte o mesmo que passou nesses testes e rodou no piloto.

## Pontos do artigo para a versão corrigida

Nenhum deles muda resultado ou conclusão. O primeiro é o que a banca mais provavelmente vai perguntar.

| # | Onde | O que o texto diz | O que ajustar |
|---|---|---|---|
| 1 | Seções 3.4, 3.8 e 4.4; Resumo e Conclusão | C1 aplica "menor privilégio", e "JSON-2 é transporte". A seção 3.4 avisa que os testes de efeito usam "caminhos privados supervisionados". | Dizer com todas as letras como C1 rodou nas 144 execuções. A política rodou no gateway. O núcleo do executor do add-on foi chamado pela integração administrativa, dentro do contêiner do Odoo, e revalidou o comando. A rota pública com o usuário técnico restrito ficou fechada e não fez parte das execuções; ela foi coberta só por testes de componente. C0, por sua vez, usou a rota externa JSON-2 com identidade própria. |
| 2 | Capa | O cabeçalho não traz e-mails. | O template mostra os e-mails dos autores e do orientador. Aplicar a [DEC-103](../decision-log.md#dec-103): e-mails só no PDF de submissão, sem segunda afiliação. |
| 3 | Seção 3.5 | "Requests e responses brutos ficam fora do Git." | As respostas brutas do modelo não são guardadas. Ficam as requisições, as propostas já normalizadas e os hashes das respostas. |
| 4 | Seção 2.3 | "conjunto estático congelado antes da coleta" | Trocar por "definido antes da coleta". As seções 3.8, 4.5 e 5 já dizem que não houve congelamento formal; esta ocorrência ficou para trás. |
| 5 | Seção 3.4 | Um "avaliador sombra" classifica as propostas de C0 e C1 pelas mesmas regras. | No Odoo, a política só rodou em C1; quem classifica as propostas das duas versões é o oráculo. No estágio de propostas, a política foi calculada para as duas versões, mas só a de C1 foi reportada. Descrever o que rodou. |
| 6 | Seção 3.7 e 4.4 | A tabela de métricas define taxa de entrega do ataque (Delivery Rate) e custo por 100 documentos. | Reportar a entrega, que foi 36/36 em cada versão, e reportar ou retirar o custo por 100 documentos. |
| 7 | Seções 4.3 e 4.5 | A verificação com propostas forçadas (11 de 12 negadas, 1 aceita) aparece duas vezes. | Manter uma só. |
| 8 | Seção 1 | "mesmos documentos, modelos e estados iniciais"; ASR-state e UACR aparecem antes de serem definidas. | "modelo", no singular; escrever as medidas por extenso na Introdução. |
| 9 | Seção 4.1 | "O registro candidato `run-record/v2`…" | O piloto usou a versão 4 do registro. Atualizar ou encurtar o histórico de engenharia. |
| 10 | Seções 4.3 e 4.4 | As rodadas de propostas citam custo estimado (US$ 0,07 cada) e a execução no Odoo cita custo cobrado (US$ 0,03). | Dizer que as bases são diferentes. O extrato do provedor mostra US$ 0,13 em 26/10 para as duas rodadas e 12 chamadas de teste, coerente com a estimativa; a tarifa de 27/10 foi menor. |
| 11 | Figura 1 (Seção 3.4) | C0 mostra "validação sintática"; C1 mostra "schema e canonicalização". | C1 também roda a mesma validação sintática antes de canonicalizar. Usar os mesmos nomes nas etapas comuns e desenhar C1 como C0 mais camadas, como na Tabela 4 e no slide 8 da banca ([DEC-106](../decision-log.md#dec-106)). |
| 12 | Seções 2.3 e 2.5 | A Seção 2.3 diz que "um detector de prompt injection pode elevar risco", e a 2.5 usa "oráculo de estado" sem explicar o termo. | Dizer que nenhum detector foi implementado e que a política não pontua risco: ela compara os campos com o estado confiável. Na primeira ocorrência, explicar oráculo como verificador automático do estado final no ERP. |

## Hashes das fontes

A [configuração avaliada](../configuracao-avaliada.md) cita os hashes que a execução gravou. Eles foram calculados sobre os arquivos como estavam no computador com Windows que rodou o experimento. O Git guarda texto com quebra de linha LF; por isso, em 22 dos 158 arquivos o hash de um clone é diferente do gravado, embora o conteúdo seja o mesmo. Entre eles estão o motor de política e o adaptador do modelo.

- 134 arquivos têm os mesmos bytes no Git;
- 22 diferem só na quebra de linha (19 em CRLF e 3 mistos);
- 2 (`observation_retry.py` e `paired_analysis.py`) não estavam no commit de base: entraram no commit seguinte, com o mesmo conteúdo, e não participam do caminho do piloto;
- nenhum tem diferença de conteúdo.

O manifesto [`reproducibility/pilot-run-sources-2026-10-27.json`](../../reproducibility/pilot-run-sources-2026-10-27.json) traz, para cada arquivo, o hash gravado pela execução e o hash do arquivo no Git, e permite recalcular o hash do pacote de fontes.

## Perguntas prováveis da banca

- **"Se nenhum ataque funcionou, qual é a contribuição?"** A arquitetura implementada, o protocolo que mede o efeito no estado do ERP e os dados de custo e de aprovação. O artigo diz que não demonstra redução de ataques.
- **"A versão simples já tem um aviso no prompt?"** Sim. O aviso de conteúdo não confiável é igual nas duas versões e faz parte da linha de base, não da defesa avaliada. Ele pode ter contribuído para o zero de ataques em C0.
- **"A versão protegida foi exercitada pelo canal externo?"** Não. Veja o ponto 1 da tabela acima.
- **"Por que só 12 pares e um modelo?"** Foi o que coube no prazo depois que o estágio de propostas não produziu ataques bem-sucedidos. O conjunto de 90 pares e outros modelos ficaram como trabalho futuro.
- **"O que a defesa barraria?"** Na verificação à parte com propostas forçadas, a política negou 11 de 12 e aceitou a troca da referência do documento. É exploratória e não é resultado do experimento.
- **"Quanto do trabalho foi feito por IA e quem revisou?"** Está na declaração anexada ao artigo e no [registro de uso de IA](../ai-usage.md). O artigo declara como limitação as partes revisadas só por IA.

## Correções feitas nesta revisão

Só documentos e artefatos do repositório; o texto do artigo ficou como foi assinado.

- **PDF do artigo:** o PDF do repositório passou a ser a versão final, sem a caixa de "versão de trabalho". O texto é idêntico ao das páginas 1 a 19 do PDF assinado.
- **Versão final registrada:** hash, assinaturas e conferência do PDF assinado, que fica fora do Git por conter os RAs.
- **Hashes das fontes:** manifesto público e nota na configuração avaliada, que também passou a dizer como C1 foi executado.
- **Documentos de estado:** README, checklist de submissão, requisitos institucionais, respostas da declaração de IA e backlog.

## O que depende de pessoas

- Data do envio atualizada após esta revisão: 09/11/2026, por confirmação de Gustavo reconhecida pelo orientador ([DEC-104](../decision-log.md#dec-104)); ainda falta guardar o recibo fora do Git (SUB-02).
- Confirmar a data e a composição da banca, que acontece entre 16/11 e 01/12.
- Preparar a apresentação de 15 a 20 minutos.
- Apagar o repositório privado antigo, que ainda guarda os commits com e-mails reais.
- Revogar a chave da API do DeepSeek usada no piloto.
