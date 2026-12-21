# 03 — DAX Intelligence

![DAX Intelligence: medidas comerciais e inteligência temporal](../assets/toolkit/03-dax.svg)

[← Modelo semântico](02-semantic-model.md) · [Toolkit](../README.md) · [Próximo: Decision Intelligence →](04-decision-intelligence.md)

**Pergunta:** quais medidas traduzem o negócio com contexto de filtro correto?

## 1. Medidas comerciais

Crie uma tabela exclusiva para medidas em **Modelagem > Nova tabela**:

```dax
Medidas = { 0 }
```

Selecione essa tabela como local das medidas. Isso mantém as definições organizadas e evita o conflito com a coluna `Vendas[Faturamento]` quando a medida recebe o mesmo nome. Oculte a coluna auxiliar (Value/Valor) no modelo para que ela não apareça na lista de campos do relatório.

Crie cada expressão de [medidas-comerciais.dax](dax/medidas-comerciais.dax) individualmente:

```dax
Faturamento = SUM(Vendas[Faturamento])

Custo Total = SUM(Vendas[Custo])

Lucro Bruto = [Faturamento] - [Custo Total]

Margem Bruta % = DIVIDE([Lucro Bruto], [Faturamento])

Pedidos = DISTINCTCOUNT(Vendas[ID_Pedido])

Ticket Medio = DIVIDE([Faturamento], [Pedidos])
```

## 2. Inteligência temporal

Com a tabela de datas marcada e relacionada, crie as medidas de [inteligencia-temporal.dax](dax/inteligencia-temporal.dax), também uma por vez.

```dax
Faturamento AA =
CALCULATE([Faturamento], SAMEPERIODLASTYEAR(DimCalendario[Data]))

Crescimento YoY % =
DIVIDE([Faturamento] - [Faturamento AA], [Faturamento AA])
```

Aplique formatos de moeda aos valores financeiros e porcentagem às razões. O DAX do arquivo usa vírgulas entre argumentos; se seu Power BI estiver configurado para separadores localizados, use o separador exigido pelo seu ambiente.

## 3. Teste de contexto

Classifique `DimCalendario[Mes]` por `Mes_Num`. Crie uma matriz com `DimCalendario[Mes]` nas linhas e `[Faturamento AA]`, `[Faturamento]` e `[Crescimento YoY %]` nos valores. Aplique um filtro ao visual: ano **2026**, meses 1 e 2. Não é necessário usar Ano nas colunas.

| Período | 2025 (AA) | 2026 | Crescimento |
| --- | ---: | ---: | ---: |
| Janeiro | R$ 1.500 | R$ 1.800 | 20,00% |
| Fevereiro | R$ 800 | R$ 1.000 | 25,00% |
| Jan–fev | R$ 2.300 | R$ 2.800 | 21,74% |

**Atenção ao total:** 21,74% é o crescimento calculado sobre os faturamentos agregados, não a média simples dos crescimentos mensais. A comparação com o ano anterior fica em branco quando não há base anterior disponível, por meio de DIVIDE (sem alternativa forçada a zero).

Na validação do relatório, a comparação temporal genérica funcionou no recorte contíguo de janeiro a fevereiro de 2026. Uma seleção de meses de múltiplos anos pode exigir outro desenho de contexto. Para o painel com períodos explicitamente fixos, utilize as medidas adicionais de [periodos-comparaveis.dax](dax/periodos-comparaveis.dax), sem substituir as medidas genéricas.

## 4. Consulta de validação

Use a exibição de consulta DAX para executar os blocos de [testes-validacao.dax](dax/testes-validacao.dax) e conferir os [resultados de referência](validacao.md).

[Avançar para o painel de decisão →](04-decision-intelligence.md)
