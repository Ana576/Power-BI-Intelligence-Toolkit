# Laboratório reproduzível

[← Início do Toolkit](../README.md)

Este caso independente permite seguir uma jornada de BI completa sem conexão a banco de dados, sem credenciais e sem dados reais. Os códigos estão em arquivos de texto para copiar e colar no Power BI Desktop.

[**Explorar o relatório interativo**](https://app.powerbi.com/view?r=eyJrIjoiNWNjNzE0YmUtMDQyMy00YzBhLTgyMzAtY2I1ODBkNjU2YTk2IiwidCI6Ijk0YjVlZDk2LTA3NWItNDkxYi1iYTYyLWVjODMyMTQzY2Y0MiJ9)

## Percurso

1. [Engenharia de dados](01-data-engineering.md) — importar, limpar e validar.
2. [Modelo semântico](02-semantic-model.md) — dimensões, calendário, relacionamentos.
3. [Inteligência DAX](03-dax-intelligence.md) — indicadores comerciais e comparação temporal.
4. [Inteligência de decisão](04-decision-intelligence.md) — montar e interpretar o painel.

## O que você precisa

- Power BI Desktop.
- Nada externo: as fontes M são tabelas embutidas, espelhadas no CSV de referência.
- Opcional: Python 3 (biblioteca padrão) para conferir a base e os resultados numéricos.

Crie um arquivo de relatório novo, siga os quatro módulos e compare os resultados com os [registros de validação](validacao.md). Para uma cópia do relatório, consulte os arquivos disponibilizados nas [releases do projeto](https://github.com/Ana576/Power-BI-Intelligence-Toolkit/releases).

### Conferência sem Power BI

No terminal, a partir da raiz do repositório:

```bash
python lab/validar_demo.py
```

O script remove a duplicata exata, normaliza campos textuais, verifica a identidade da linha e calcula os totais e comparativos. Ele não executa a linguagem M nem DAX. A validação no Power BI Desktop foi realizada separadamente, com a consulta DAX dos indicadores comerciais e a matriz de comparação temporal.

> [!NOTE]
> Todos os registros são fictícios. São seis pedidos únicos em quatro meses observados (jan/fev de 2025 e jan/fev de 2026). Os outros meses não contêm transações na fixture; isso não é evidência de desempenho anual real.
