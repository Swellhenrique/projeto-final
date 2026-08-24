import pytest
import csv
from calculos import area_cubo, area_piramide


# ===================================================
# Testes da área do cubo
# ===================================================

def test_area_cubo_positivo():
    assert area_cubo(2) == 24


def test_area_cubo_negativo():
    assert area_cubo(2) != 30


# ===================================================
# Teste da área da pirâmide usando CSV
# ===================================================

def test_area_piramide_csv():

    with open("fixtures/dados_piramide.csv", newline="", encoding="utf-8") as arquivo:

        leitor = csv.DictReader(arquivo)

        for linha in leitor:

            area_base = float(linha["area_base"])
            altura = float(linha["altura"])
            resultado = float(linha["resultado"])

            assert area_piramide(area_base, altura) == resultado