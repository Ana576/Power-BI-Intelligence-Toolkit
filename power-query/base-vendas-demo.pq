let
    // Dados fictícios para testes de BI
    Fonte = #table(
        type table [
            ID_Pedido = text,
            Data_Venda = date,
            Valor_Venda = Currency.Type,
            Valor_Custo = Currency.Type,
            Quantidade = Int64.Type
        ],
        {
            {"001", #date(2025,1,10), 1000, 600, 2},
            {"002", #date(2025,1,20), 500, 300, 1},
            {"003", #date(2025,2,15), 800, 500, 2},
            {"004", #date(2026,1,10), 800, 450, 1},
            {"004", #date(2026,1,10), 400, 250, 1},
            {"005", #date(2026,1,20), 600, 350, 1},
            {"006", #date(2026,2,15), 1000, 650, 2}
        }
    )
in
    Fonte
