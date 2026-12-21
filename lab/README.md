# Laboratório reproduzível

[← Início do Toolkit](../README.md)

Este caso independente permite seguir uma jornada de BI completa sem conexão a banco de dados, sem credenciais e sem dados reais. Os códigos estão em arquivos de texto para copiar e colar no Power BI Desktop.

## Percurso

1. [Engenharia de dados](./01-data-engineering.md) — importar, limpar e validar.
2. [Modelo semântico](./02-semantic-model.md) — dimensões, calendário, relacionamentos.
3. [Inteligência DAX](./03-dax-intelligence.md) — indicadores comerciais e comparação temporal.
4. [Inteligência de decisão](./04-decision-intelligence.md) — montar e interpretar o painel.

## O que você precisa

- Power BI Desktop.
- Nada externo: as fontes M são tabelas embutidas, espelhadas no CSV de referência.
- Opcional: Python 3 (biblioteca padrão) para conferir a base e os resultados numéricos.

### Conferência sem Power BI

No terminal, a partir da raiz do repositório:

```bash
python lab/validar_demo.py
```

O script remove a duplicata exata, normaliza campos textuais, verifica a identidade da linha e calcula os totais e comparativos. Ele **não executa a linguagem M nem DAX**.

Na ferramenta Power BI Desktop, siga os quatro módulos e confira a aba de validação. O relatório PBIX não é fornecido: a proposta é construí-lo e compreender o fluxo.

> [!NOTE]
> Todos os registros são fictícios. São seis pedidos únicos em quatro meses observados (jan/fev de 2025 e jan/fev de 2026). Os outros meses não contêm transações na fixture; isso não é evidência de desempenho anual real.
