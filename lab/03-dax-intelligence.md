# 03 — DAX Intelligence

![DAX Intelligence: medidas comerciais e inteligência temporal](../assets/toolkit/03-dax.svg)

[← Modelo semântico](./02-semantic-model.md) · [Toolkit](../README.md) · [Próximo: Decision Intelligence →](./04-decision-intelligence.md)

**Pergunta:** quais medidas traduzem o negócio com contexto de filtro correto?

## 1. Medidas comerciais

Selecione a tabela `Vendas` e crie uma **nova medida** para cada expressão, individualmente. As definições estão em [medidas-comerciais.dax](./dax/medidas-comerciais.dax).

```dax
Faturamento = SUM(Vendas[Faturamento])

Custo Total = SUM(Vendas[Custo])

Lucro Bruto = [Faturamento] - [Custo Total]

Margem Bruta % = DIVIDE([Lucro Bruto], [Faturamento])

Pedidos = DISTINCTCOUNT(Vendas[ID_Pedido])

Ticket Medio = DIVIDE([Faturamento], [Pedidos])
```

É importante criar uma medida por vez. Os nomes das medidas são referenciados entre colchetes e os nomes das colunas são qualificados pela tabela.

## 2. Inteligência temporal

Com a tabela de datas marcada e relacionada, crie as medidas de [inteligencia-temporal.dax](./dax/inteligencia-temporal.dax), também uma por vez.

```dax
Faturamento AA =
    CALCULATE([Faturamento], SAMEPERIODLASTYEAR(DimCalendario[Data]))

Crescimento YoY % =
    DIVIDE([Faturamento] - [Faturamento AA], [Faturamento AA])
```

Aplique formatos de moeda aos valores financeiros e porcentagem às razões. O DAX do arquivo usa vírgulas entre argumentos; se seu Power BI estiver configurado para separadores localizados, use o separador exigido pelo seu ambiente.

## 3. Teste de contexto

Crie uma tabela com `DimCalendario[Ano]`, `DimCalendario[Mes]`, `[Faturamento]` e `[Crescimento YoY %]`. Compare somente janeiro e fevereiro de cada ano.

| Período | 2025 | 2026 | Crescimento |
| --- | ---: | ---: | ---: |
| Janeiro | R$ 1.500 | R$ 1.800 | 20,00% |
| Fevereiro | R$ 800 | R$ 1.000 | 25,00% |
| Jan–fev | R$ 2.300 | R$ 2.800 | 21,74% |

**Atenção ao total:** 21,74% é o crescimento calculado sobre os faturamentos agregados, não a média simples dos crescimentos mensais. A comparação com o ano anterior fica em branco quando não há base anterior disponível, por meio de DIVIDE (sem alternativa forçada a zero).

[**Avançar para o painel de decisão →**](./04-decision-intelligence.md)
