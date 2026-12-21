let
    Fonte = #table(
        type table [ID_Produto = text, Produto = text, Categoria = text],
        {
            {"PR01", "Produto A", "Linha 1"},
            {"PR02", "Produto B", "Linha 1"},
            {"PR03", "Produto C", "Linha 2"}
        }
    )
in
    Fonte
