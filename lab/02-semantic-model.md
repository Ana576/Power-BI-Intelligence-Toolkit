# 02 — Semantic Model

![Semantic Model: relações entre a tabela fato e dimensões](../assets/toolkit/02-model.svg)

[← Engenharia](./01-data-engineering.md) · [Toolkit](../README.md) · [Próximo: DAX Intelligence →](./03-dax-intelligence.md)

**Pergunta:** como garantir que os filtros tenham significado e propaguem corretamente?

![Modelo estrela: DimCalendario, DimProduto e DimCanal filtram Vendas, com relações um-para-muitos e direção única.](../assets/toolkit/semantic-model.svg)

## Construção das dimensões

No Editor do Power Query, crie duas consultas em branco e cole o conteúdo dos respectivos arquivos:

- [DimProduto.pq](./power-query/DimProduto.pq) — catálogo sintético com três chaves de produto.
- [DimCanal.pq](./power-query/DimCanal.pq) — catálogo sintético com três canais.

Renomeie as consultas com esses mesmos nomes e aplique as alterações.

No Power BI Desktop, selecione **Modelagem > Nova tabela** e insira a definição de [DimCalendario.dax](./dax/DimCalendario.dax). O calendário usa anos inteiros de 2025 e 2026, incluindo datas sem venda.

Marque `DimCalendario` como tabela de datas e selecione a coluna `Data`. Classifique `Mes` por `Mes_Num` e `AnoMes` por `AnoMes_Ordem`.

## Relacionamentos

Na exibição de modelo, configure relações ativas de cardinalidade **um para muitos (1:*)**, com direção de filtro única, da dimensão para a fato.

| Lado 1 (dimensão) | Lado * (fato) |
| --- | --- |
| DimCalendario[Data] | Vendas[Data_Venda] |
| DimProduto[ID_Produto] | Vendas[ID_Produto] |
| DimCanal[Canal] | Vendas[Canal] |

Use uma coluna de data sem horário em ambos os lados da relação temporal. Não é necessário relacionar as três dimensões entre si. Use campos das dimensões em segmentações de dados e eixos.

## Por que um esquema estrela?

A tabela fato contém os eventos e valores agregáveis. As dimensões oferecem o contexto descritivo; suas chaves precisam ser únicas. O desenho permite filtrar o mesmo conjunto de fatos por tempo, produto ou canal sem relações ambíguas.

A granularidade da fato é **um item de pedido**. Pedidos são contados com DISTINCTCOUNT, para que um futuro pedido com vários itens não seja contado repetidamente.

[**Avançar para a inteligência DAX →**](./03-dax-intelligence.md)
