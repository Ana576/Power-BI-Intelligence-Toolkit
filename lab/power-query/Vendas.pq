let
    // Base sintética autônoma, espelhada em dados/vendas-brutas.csv.
    Fonte = #table(
        type table [
            ID_Linha = text, ID_Pedido = text, Data_Venda = date,
            ID_Produto = text, Canal = text,
            Faturamento = number, Custo = number
        ],
        {
            {"L001", "P2025-001", #date(2025, 1, 5), "PR01", "Online", 900, 540},
            {"L002", "P2025-002", #date(2025, 1, 20), "PR02", "Loja", 600, 360},
            {"L003", "P2025-003", #date(2025, 2, 10), "PR03", "Parceiro", 800, 500},
            {"L004", "P2026-001", #date(2026, 1, 4), "PR01", " Online ", 1000, 600},
            {"L005", "P2026-002", #date(2026, 1, 18), "PR02", "Loja", 800, 480},
            {"L006", "P2026-003", #date(2026, 2, 14), "PR03", "Parceiro", 1000, 620},
            {"L002", "P2025-002", #date(2025, 1, 20), "PR02", "Loja", 600, 360}
        }
    ),
    Textos = Table.TransformColumns(
        Fonte,
        {
            {"ID_Linha", Text.Trim, type text},
            {"ID_Pedido", Text.Trim, type text},
            {"ID_Produto", Text.Trim, type text},
            {"Canal", Text.Trim, type text}
        }
    ),
    Tipos = Table.TransformColumnTypes(
        Textos,
        {{"Faturamento", Currency.Type}, {"Custo", Currency.Type}}
    ),
    SemDuplicatas = Table.Distinct(Tipos),
    Invalidas = Table.SelectRows(
        SemDuplicatas,
        each
            if List.Contains(Record.FieldValues(_), null) then true
            else
                List.Contains({[ID_Linha], [ID_Pedido], [ID_Produto], [Canal]}, "")
                or [Faturamento] < 0 or [Custo] < 0
                or not List.Contains({"PR01", "PR02", "PR03"}, [ID_Produto])
                or not List.Contains({"Online", "Loja", "Parceiro"}, [Canal])
    ),
    Validada =
        if Table.RowCount(Invalidas) > 0 then error "Linhas inválidas: revise a origem."
        else if Table.RowCount(SemDuplicatas) <> List.Count(List.Distinct(SemDuplicatas[ID_Linha]))
            then error "ID_Linha duplicado com valores divergentes."
        else SemDuplicatas
in
    Validada
