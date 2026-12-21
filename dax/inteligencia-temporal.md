
# Inteligência Temporal em DAX

Medidas para análises históricas, comparações de desempenho e acompanhamento de tendências no Power BI.

## Pré-requisitos

- Tabela Vendas com a coluna Data_Venda.
- Medida [Faturamento Total].
- Tabela calendário contínua, marcada como tabela de datas.
- Relacionamento ativo entre Calendario[Date] e Vendas[Data_Venda].

## Tabela calendário

```dax
Calendario =
ADDCOLUMNS(
    CALENDAR(
        DATE(YEAR(MIN(Vendas[Data_Venda])), 1, 1),
        DATE(YEAR(MAX(Vendas[Data_Venda])), 12, 31)
    ),
    "Ano", YEAR([Date]),
    "Mes", FORMAT([Date], "mmmm"),
    "MesNumero", MONTH([Date]),
    "Trimestre", "T" & QUARTER([Date])
)
```

## Faturamento acumulado no ano (YTD)

```dax
Faturamento YTD =
CALCULATE(
    [Faturamento Total],
    DATESYTD(Calendario[Date])
)
```

## Faturamento acumulado no mês (MTD)

```dax
Faturamento MTD =
CALCULATE(
    [Faturamento Total],
    DATESMTD(Calendario[Date])
)
```

## Faturamento do ano anterior

```dax
Faturamento LY =
CALCULATE(
    [Faturamento Total],
    SAMEPERIODLASTYEAR(Calendario[Date])
)
```

## Crescimento anual (YoY)

```dax
Crescimento YoY % =
DIVIDE(
    [Faturamento Total] - [Faturamento LY],
    [Faturamento LY]
)
```

## Faturamento dos últimos 30 dias

```dax
Faturamento 30D =
CALCULATE(
    [Faturamento Total],
    DATESINPERIOD(
        Calendario[Date],
        MAX(Calendario[Date]),
        -30,
        DAY
    )
)
```

## Média móvel diária de 30 dias

```dax
Media Movel 30D =
AVERAGEX(
    DATESINPERIOD(
        Calendario[Date],
        MAX(Calendario[Date]),
        -30,
        DAY
    ),
    COALESCE([Faturamento Total], 0)
)
```

## Boas práticas

- Classifique Mes pela coluna MesNumero.
- Formate o crescimento YoY como percentual.
- Utilize a tabela Calendario nos filtros temporais.
- Valide períodos incompletos antes de interpretar comparações.
- Na média móvel, dias sem vendas são considerados como zero.

---

Ana Vitória Rodrigues | Microsoft PL-300
