# Registro de validação — laboratório comercial

[← Percurso completo](README.md) · [Toolkit](../README.md)

**Execução no Power BI Desktop: 21/12/2026.** Escopo: base sintética do laboratório (sete linhas brutas, seis pedidos válidos), comparações entre janeiro e fevereiro de 2025 e 2026. Não corresponde a dados ou resultados de uma empresa real.

## Evidências e resultados

| Verificação | Referência | Resultado observado |
| --- | ---: | ---: |
| Linhas após limpeza no Power Query | 6 | 6 |
| Qualidade da visualização de dados | 0 erro; 0 vazio | 0 erro; 0 vazio |
| Faturamento | R$ 5.100 | R$ 5.100 |
| Custo total | R$ 3.100 | R$ 3.100 |
| Lucro bruto | R$ 2.000 | R$ 2.000 |
| Margem bruta | 39,22% | 39,22% no cartão |
| Pedidos | 6 | 6 |
| Ticket médio | R$ 850 | R$ 850 |
| Faturamento jan–fev 2025 | R$ 2.300 | R$ 2.300 |
| Faturamento jan–fev 2026 | R$ 2.800 | R$ 2.800 |
| Crescimento comparável | 21,74% | 21,74% |

Os indicadores comerciais foram conferidos por uma consulta DAX e apresentados no relatório. A comparação temporal foi conferida em uma matriz filtrada para janeiro e fevereiro de 2026, e o painel executivo foi ajustado para utilizar medidas de comparação com os períodos fixos explicitados no cabeçalho.

## Referência de testes adicionais

As consultas em [dax/testes-validacao.dax](dax/testes-validacao.dax) permitem repetir a inspeção dos totais e testar cenários. O bloco A reproduz a consulta já executada. Os blocos B e C são consultas adicionais propostas, ainda não registradas como executadas neste histórico.

Para o recorte **Canal = Online**:

| Indicador | Resultado esperado |
| --- | ---: |
| Faturamento | R$ 1.900 |
| Custo | R$ 1.140 |
| Lucro bruto | R$ 760 |
| Margem bruta | 40,00% |
| Pedidos | 2 |
| Ticket médio | R$ 950 |
| Crescimento comparável | 11,11% |

O teste de interação do slicer deve ser registrado separadamente; a presença do controle no relatório não comprova, por si só, sua validação.

## Limites

A fixture é adequada à compreensão do fluxo analítico e à conferência dos cálculos de referência. Cada pedido tem um item, e as combinações de produto e canal são limitadas. Ela não comprova escalabilidade, cobertura de todos os casos de qualidade, funcionamento em fontes externas, segurança em produção ou desempenho com grande volume de dados.

[Ver o relatório interativo](https://app.powerbi.com/view?r=eyJrIjoiNWNjNzE0YmUtMDQyMy00YzBhLTgyMzAtY2I1ODBkNjU2YTk2IiwidCI6Ijk0YjVlZDk2LTA3NWItNDkxYi1iYTYyLWVjODMyMTQzY2Y0MiJ9)
