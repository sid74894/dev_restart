"""
GH#57052

This file provides a definition for the
`extern int pandas_is_NA(PyTypeObject *t);`
declaration in pandas/_libs/include/pandas/vendored/klib/khash_python.h.
It should be included in every *.pyx file that includes khash_python.h
in order for each *.so (compiled from *.pyx files) to have a definition
for the forward-declared pandas_is_NA.
"""
from cpython.object cimport (
    Py_TYPE,
    PyTypeObject,
)

from pandas._libs.missing cimport C_NA


cdef public bint pandas_is_NA(PyTypeObject *t):
    return t == Py_TYPE(C_NA)
