import numpy as np
from mwe_linalg.compiled import mwe_linalg_c as backend


def linsolve(A, b):
    n = len(b)
    x = np.zeros_like(b)
    backend.linsolve_c(n, A, b, x)
    return x
