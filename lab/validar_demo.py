"""Validação reproduzível da fixture sintética. Não executa M nem DAX."""
import csv
from collections import defaultdict
from datetime import date
from decimal import Decimal
from pathlib import Path

def main():
    path = Path(__file__).resolve().parent / "dados" / "vendas-brutas.csv"
    with path.open(encoding="utf-8", newline="") as file:
        raw = list(csv.DictReader(file))
    normalized = [{k: v.strip() for k, v in row.items()} for row in raw]
    unique = list({tuple(row.items()): row for row in normalized}.values())
    ids = set()
    months = defaultdict(Decimal)
    years = defaultdict(Decimal)
    revenue = cost = Decimal(0)
    for row in unique:
        assert all(row.values()), "Campo obrigatório ausente"
        assert row["ID_Linha"] not in ids, "Chave duplicada com valores divergentes"
        ids.add(row["ID_Linha"])
        when = date.fromisoformat(row["Data_Venda"])
        assert row["ID_Produto"] in {"PR01", "PR02", "PR03"}, "Produto órfão"
        assert row["Canal"] in {"Online", "Loja", "Parceiro"}, "Canal órfão"
        amount, expense = Decimal(row["Faturamento"]), Decimal(row["Custo"])
        assert amount >= 0 and expense >= 0, "Valor negativo inesperado"
        revenue += amount
        cost += expense
        months[(when.year, when.month)] += amount
        years[when.year] += amount
    orders = len({row["ID_Pedido"] for row in unique})
    profit = revenue - cost
    margin = profit / revenue * 100
    yoy = (years[2026] - years[2025]) / years[2025] * 100
    assert (len(raw), len(unique), orders) == (7, 6, 6)
    assert (revenue, cost, profit) == (5100, 3100, 2000)
    assert margin.quantize(Decimal(".01")) == Decimal("39.22")
    assert revenue / orders == 850
    assert dict(months) == {(2025, 1): 1500, (2025, 2): 800, (2026, 1): 1800, (2026, 2): 1000}
    assert dict(years) == {2025: 2300, 2026: 2800}
    assert yoy.quantize(Decimal(".01")) == Decimal("21.74")
    print(f"Linhas brutas: {len(raw)} | Linhas válidas: {len(unique)}")
    print(f"Faturamento: {revenue} | Custo: {cost} | Lucro: {profit}")
    print(f"Margem: {margin:.2f}% | Pedidos: {orders} | Ticket: {revenue / orders}")
    print(f"Jan-fev 2025: {years[2025]} | Jan-fev 2026: {years[2026]} | YoY: {yoy:.2f}%")
    print("OK: validações da base e resultados de referência.")

if __name__ == "__main__":
    main()
