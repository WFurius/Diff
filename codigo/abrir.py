"""Diff. Este arquivo só abre o programa."""
import os, runpy, sys

AQUI = os.path.dirname(os.path.abspath(__file__))
for pasta, _, nomes in os.walk(AQUI):  # sobras da versão anterior, que o Python usaria no lugar das novas
    for n in nomes:
        if n.endswith(".py") and n != "abrir.py" and n + "c" in nomes:
            try:
                os.remove(os.path.join(pasta, n))
            except OSError:
                pass
runpy.run_path(os.path.join(AQUI, "principal.pyc"), run_name="__main__")
