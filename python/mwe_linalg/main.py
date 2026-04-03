import numpy as np
from mwe_linalg.compiled import mwe_linalg_c


def linsolve(A, b):
    n = len(b)
    x = np.zeros_like(b)
    mwe_linalg_c.linsolve_c(n, A, b, x)
    return x
