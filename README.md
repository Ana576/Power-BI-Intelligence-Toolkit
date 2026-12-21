# Power BI Intelligence Toolkit

![Power BI Intelligence Toolkit — Ana Rodrigues. Demonstração de indicadores de vendas de 2025 e 2026.](./toolkit-hero.svg)

**Uma biblioteca prática para transformar dados em inteligência de decisão.**

Desenvolvida por Ana Vitória Rodrigues, Microsoft Certified: Power BI Data Analyst Associate (PL-300). O projeto reúne soluções reutilizáveis de Business Intelligence, análise de dados e engenharia de dados, com exemplos reproduzíveis e documentação em português.

## Explore o toolkit

| Módulo | Recursos |
|---|---|
| [**DAX Comercial**](./dax/indicadores-comerciais.md) | Faturamento, custos, lucro, margem, pedidos e ticket médio |
| [**Inteligência Temporal**](./dax/inteligencia-temporal.md) | Calendário, YTD, MTD, YoY, janela móvel e média móvel |
| [**Power Query — base demonstrativa**](./power-query/base-vendas-demo.pq) | Dados sintéticos em linguagem M para reproduzir os exemplos |

## Reproduza a análise

1. Abra o Power BI Desktop e crie uma consulta em branco no Power Query.
2. Insira o [código M da base demonstrativa](./power-query/base-vendas-demo.pq) no Editor Avançado e nomeie a consulta `Vendas`.
3. Crie as [medidas comerciais](./dax/indicadores-comerciais.md).
4. Crie a tabela calendário, marque-a como tabela de datas e relacione `Calendario[Date]` a `Vendas[Data_Venda]`.
5. Implemente as [medidas temporais](./dax/inteligencia-temporal.md) e compare os resultados com os valores esperados abaixo.

> [!NOTE]
> Os dados são fictícios. As medidas foram documentadas e os resultados esperados foram calculados a partir da base; a validação no Power BI Desktop ainda está pendente. Não há dados empresariais ou pessoais neste exemplo.

## Resultados esperados

| Indicador | Resultado |
|---|---:|
| Faturamento total | R$ 5.100 |
| Custo total | R$ 3.100 |
| Lucro bruto | R$ 2.000 |
| Margem bruta | 39,22% |
| Pedidos distintos | 6 |
| Ticket médio | R$ 850 |
| Faturamento de 2025 | R$ 2.300 |
| Faturamento de 2026 | R$ 2.800 |
| Crescimento anual (2026 vs. 2025) | 21,74% |

## Em desenvolvimento

- [x] DAX comercial e inteligência temporal
- [x] Base demonstrativa em Power Query
- [ ] Validação no Power BI Desktop
- [ ] Engenharia de dados e integração de APIs
- [ ] Modelagem dimensional
- [ ] Biblioteca Deneb / Vega-Lite
- [ ] Exemplos de dashboards executivos

## Sobre a autora

**Ana Vitória Rodrigues** · Business Intelligence & Decision Intelligence · Salvador, Bahia, Brasil

Microsoft Certified: Power BI Data Analyst Associate (PL-300).

[LinkedIn](https://www.linkedin.com/in/anarodriguespbi/) · [GitHub](https://github.com/Ana576)

Se o toolkit ajudou no seu trabalho, considere deixar uma estrela no repositório. Sugestões e relatos de erros são bem-vindos nas Issues.
