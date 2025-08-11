# Processamento de Pedidos em Lote – COBOL

## Visão Geral

Este projeto simula um sistema de processamento de pedidos em lote.
O programa lê um arquivo com pedidos, valida cada registro, separa os válidos dos inválidos e gera um relatório com o resumo do processamento.

## O que o sistema faz

* **Lê pedidos** a partir de um arquivo sequencial (`ORDERS.DAT`)
* **Valida dados** de quantidade e preço
* **Separa registros** em:

  * `VALID_ORDERS.DAT` (pedidos válidos)
  * `INVALID_ORDERS.DAT` (pedidos inválidos)
* **Gera relatório** (`ORDER_REPORT.RPT`) com detalhes, status e mensagens de erro
* **Mostra totais**: pedidos processados, válidos, inválidos e valor total
* **Paginação automática** a cada 50 linhas no relatório, com cabeçalho

## Estrutura de Arquivos

* `ORDERPROC.COB` – Código-fonte do programa
* `ORDERS.DAT` – Arquivo de entrada com os pedidos
* `VALID_ORDERS.DAT` – Saída de pedidos válidos
* `INVALID_ORDERS.DAT` – Saída de pedidos inválidos
* `ORDER_REPORT.RPT` – Relatório final

## Formato de `ORDERS.DAT`

* Posições 1–5: ID do Pedido (numérico)
* Posições 6–10: ID do Cliente (numérico)
* Posições 11–20: Código do Item (alfanumérico)
* Posições 21–23: Quantidade (numérico)
* Posições 24–28: Preço (sem ponto decimal, ex.: 150 = 1,50)
* Posição 29: Status (`A` = ativo, `I` = inválido)

## Como Executar

**Pré-requisito:** compilador COBOL (ex.: GnuCOBOL)

1. Acesse a pasta do projeto:

   ```bash
   cd cobol_projects/batch_order_processing
   ```

2. Crie o arquivo `ORDERS.DAT` no formato indicado, se ainda não existir.

3. Compile:

   ```bash
   cobc -x ORDERPROC.COB
   ```

4. Execute:

   ```bash
   ./ORDERPROC
   ```

5. Verifique os arquivos gerados:
   `VALID_ORDERS.DAT`, `INVALID_ORDERS.DAT`, `ORDER_REPORT.RPT`

## Habilidades demonstradas

* Processamento de arquivos sequenciais
* Validação de dados e regras de negócio
* Controle de grandes volumes em lote
* Geração de relatórios formatados com cabeçalhos e totalizadores
* Paginação automática
* Manipulação de valores monetários e quantidades
* Uso de `IF` e `EVALUATE` para controle de fluxo