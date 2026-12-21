
# Indicadores comerciais em DAX

Biblioteca de medidas reutilizáveis para dashboards comerciais desenvolvidos no Power BI.

## Estrutura de dados esperada

Tabela `Vendas`, com as colunas:

- ID_Pedido
- Valor_Venda
- Valor_Custo
- Quantidade

## Faturamento total

```dax
Faturamento Total = SUM(Vendas[Valor_Venda])
```

## Custo total

```dax
Custo Total = SUM(Vendas[Valor_Custo])
```

## Lucro bruto

```dax
Lucro Bruto = [Faturamento Total] - [Custo Total]
```

## Margem bruta (%)

```dax
Margem Bruta % = DIVIDE([Lucro Bruto], [Faturamento Total])
```

## Total de pedidos

```dax
Total de Pedidos = DISTINCTCOUNT(Vendas[ID_Pedido])
```

## Ticket médio

```dax
Ticket Médio = DIVIDE([Faturamento Total], [Total de Pedidos])
```

## Quantidade vendida

```dax
Quantidade Vendida = SUM(Vendas[Quantidade])
```

## Aplicação

As medidas podem ser utilizadas em dashboards de vendas, rentabilidade e desempenho comercial.

Formate a margem bruta como percentual e os indicadores financeiros como moeda.

---

Desenvolvido por Ana Vitória Rodrigues | Microsoft PL-300
