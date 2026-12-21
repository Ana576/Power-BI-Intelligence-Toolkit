# 01 — Data Engineering

![Data Engineering: de registros brutos a dados qualificados](../assets/toolkit/01-engineering.svg)

[← Toolkit](../README.md) · [Percurso completo](./README.md) · [Próximo: Semantic Model →](./02-semantic-model.md)

**Pergunta:** como transformar registros comerciais em uma fonte consistente de análise?

## A fonte

A [base bruta sintética](./dados/vendas-brutas.csv) contém sete linhas, incluindo uma duplicata exata intencional. Cada linha válida representa um item de pedido; nesta amostra, cada pedido contém apenas um item. Os identificadores de linha são únicos depois da remoção da duplicata.

| Campo | Tipo | Finalidade |
| --- | --- | --- |
| ID_Linha | Texto | Identidade da linha de venda |
| ID_Pedido | Texto | Identidade do pedido |
| Data_Venda | Data | Data da transação |
| ID_Produto | Texto | Chave de produto |
| Canal | Texto | Canal comercial |
| Faturamento | Moeda | Receita bruta da linha |
| Custo | Moeda | Custo da linha |

## Pipeline no Power Query

1. No Power BI Desktop, selecione **Transformar dados > Nova fonte > Consulta nula** (consulta em branco).
2. Abra o Editor Avançado e substitua o conteúdo pelo [código M de Vendas](./power-query/Vendas.pq).
3. Renomeie a consulta para `Vendas`.
4. Confira a remoção da duplicata, a normalização de espaços e os tipos.
5. Carregue os dados ao modelo.

O código contém validações explícitas de nulos, chaves, duplicidade de identificadores após deduplicação e valores negativos. A validação falha deliberadamente se a fixture quebrar essas regras; não descarta lançamentos inconsistentes sem registro.

> A deduplicação elimina somente linhas idênticas. Em um cenário real, uma duplicata de chave com valores divergentes precisa de regra de resolução e investigação.

### Resultado esperado

| Verificação | Valor |
| --- | ---: |
| Linhas na fonte bruta | 7 |
| Duplicatas exatas removidas | 1 |
| Linhas válidas | 6 |
| Pedidos distintos | 6 |
| Receita | R$ 5.100 |
| Custo | R$ 3.100 |

A referência [validar_demo.py](./validar_demo.py) reproduz esses controles sobre o CSV usando a biblioteca padrão Python.

[**Avançar para o modelo semântico →**](./02-semantic-model.md)
