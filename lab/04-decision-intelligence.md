# 04 — Decision Intelligence

![Decision Intelligence: do indicador à interpretação](../assets/toolkit/04-decision.svg)

[← DAX](./03-dax-intelligence.md) · [Toolkit](../README.md) · [Reproduzir o laboratório](./README.md)

**Pergunta:** o que os dados permitem concluir, e quais decisões ainda precisam de investigação?

![Painel comercial demonstrativo com dados sintéticos calculados do exemplo.](../assets/toolkit/decision-dashboard.svg)

## Monte o relatório no Power BI

1. Crie cartões com **Faturamento**, **Lucro Bruto**, **Margem Bruta %**, **Pedidos** e **Ticket Medio**.
2. Crie um gráfico de colunas agrupadas: eixo `DimCalendario[Mes]`, legenda `DimCalendario[Ano]`, valor `[Faturamento]`.
3. No gráfico, filtre `Mes_Num` para 1 e 2. Mantenha os dois anos.
4. Em um cartão separado, use `[Crescimento YoY %]`, filtre **2026** e **jan–fev** neste visual. Não aplique esse filtro de ano aos cartões de total geral.
5. Utilize os slicers de produto e canal para investigar outras dimensões, deixando clara a seleção ativa.

## Resultados de referência

| Indicador | Valor esperado |
| --- | ---: |
| Faturamento total | R$ 5.100 |
| Custo total | R$ 3.100 |
| Lucro bruto | R$ 2.000 |
| Margem bruta | 39,22% |
| Pedidos | 6 |
| Ticket médio | R$ 850 |
| Faturamento jan–fev 2025 | R$ 2.300 |
| Faturamento jan–fev 2026 | R$ 2.800 |
| Crescimento no período comparável | +21,74% |

## Da leitura à hipótese

- **Sinal observado:** a receita demonstrativa cresceu R$ 500 entre os períodos comparáveis.
- **Investigação sugerida:** decompor esse crescimento por produto, canal e ticket médio, sem inferir causalidade somente pela variação do faturamento.
- **Decisão possível:** solicitar mais observações e contexto operacional antes de propor mudança de estratégia.

Os números deste exemplo foram calculados pelo [script de referência](./validar_demo.py). A base é intencionalmente muito pequena e não representa resultados de uma empresa real. A validação efetiva das medidas no Power BI Desktop ainda está pendente.

**Próximo passo de evolução:** conectar uma fonte externa não sensível, ampliar o histórico e implementar testes de qualidade em produção.

[**Voltar ao início do Toolkit →**](../README.md)
