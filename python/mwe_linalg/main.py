from mwe_linalg.compiled import mwe_linalg_c


def say_hello():
    mwe_linalg_c.say_hello_c()
