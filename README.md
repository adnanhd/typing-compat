# typing-compat

One import for typing names across Python versions: `from typing_compat import *` gives the names of `typing`, taken from `typing_extensions` (or a fallback) where the running Python lacks them, plus a few helpers. Version 0.2.0 (`typing_compat/_version.py`), `python_requires >= 3.7`, one dependency: `typing_extensions`.

## Status

On Python 3.9 and later the package does not import: `py3m9.py` imports `AbstractSet` from `collections.abc`, which has no such name, so `import typing_compat`, and with it every test module, raises `ImportError`.

## Layout

```
typing_compat/
  __init__.py       star-imports the modules below and defines __all__
  typing_compat.py  base names, helpers, get_version_info, print_version_info
  py3m5.py          3.5: List, Dict, Set, Tuple, Iterable, Mapping, Sequence, Generator,
                    NamedTuple, NewType, Text, AnyStr, Pattern, Match, IO, Supports*
  py3m6.py          3.6: ClassVar, Type, PathLike, Container, Sized, AbstractSet,
                    MutableSet, ItemsView, KeysView, ValuesView, NoReturn, ByteString
  py3m7.py          3.7: ForwardRef, OrderedDict, Counter, ChainMap, Deque, DefaultDict
  py3m8.py          3.8: Literal, Protocol, TypedDict, Final, runtime_checkable,
                    get_args, get_origin, SupportsIndex
  py3m9.py          3.9: built-in generics and collections.abc (Collection, Reversible, ...)
  py3m10.py         3.10: ParamSpec, TypeGuard, Concatenate, Annotated, TypeAlias,
                    EllipsisType, UnionType, UnionOf
  py3m11.py         3.11: Self, Never, Required, NotRequired, LiteralString,
                    TypeVarTuple, Unpack
  py3m12.py         3.12: Hashable, Buffer, override, TypeIs
  _version.py       __version__
```

Each `py3mN.py` also exports a flag `PY3N_PLUS` (`PY35_PLUS` to `PY312_PLUS`). `UnionOf(str, int)` builds `str | int` on 3.10+ and `Union[str, int]` before. The helpers in `typing_compat.py` are `is_optional`, `is_list_like`, `is_dict_like`, `is_generator_like`, `is_pathlike`, `create_generic_alias`, `is_generic`, `is_typing_generic`, `get_type_hints_compat`, `get_never_type`, `get_self_type` and `NoneType`; `get_version_info()` returns the library and Python versions and the supported features, and `print_version_info()` prints them.

## Use

```python
from typing_compat import *
from typing_compat import Literal, Protocol, TypedDict, ParamSpec, Self, override

@runtime_checkable
class Drawable(Protocol):
    def draw(self) -> None: ...

P = ParamSpec("P")
StringOrInt = UnionOf(str, int)
```

## Install

```bash
pip install .            # from the checkout
pip install -e ".[dev]"  # with pytest, black and flake8
```

The metadata is in `setup.cfg`; `setup.py` only reads the version. `setup.cfg` still declares the placeholder console script `your_command = your_package.module:function`.

## Tests

```bash
pytest tests/ -v                  # one test file per module: tests/test_py3m5.py ... test_py3m12.py, test_typing_compat.py
./deploy.sh                       # installs pytest, pytest-cov, black, flake8, pyright; runs pytest --cov, pyright, black --check, flake8
```

## On this machine

The checkout is `~/src/misc/pylibs/typing-compat`; it is not installed. The system Python is 3.14, where the import fails as described above.

## License

MIT (declared in `setup.cfg`).
