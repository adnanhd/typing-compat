:title: typing-compat
:section: 7
:footer: typing-compat 0.2.0
:header: Miscellaneous Information Manual

NAME
====

typing-compat - one import for the names of typing across Python versions

SYNOPSIS
========

::

   from typing_compat import *
   from typing_compat import Literal, Protocol, TypedDict, ParamSpec, Self, override

DESCRIPTION
===========

typing-compat is a Python package, imported as ``typing_compat``.
``from typing_compat import *`` gives the names of ``typing``, taken from ``typing_extensions`` or from a fallback
where the running Python lacks them, and a few helpers.
It declares ``python_requires >= 3.7`` and one dependency, ``typing_extensions``.

On Python 3.9 and later the package does not import.
``py3m9.py`` imports ``AbstractSet`` from ``collections.abc``, which has no such name, so ``import typing_compat``
raises ``ImportError``, and with it every test module does.

USAGE
=====

::

   from typing_compat import *
   from typing_compat import Literal, Protocol, TypedDict, ParamSpec, Self, override

   @runtime_checkable
   class Drawable(Protocol):
       def draw(self) -> None: ...

   P = ParamSpec("P")
   StringOrInt = UnionOf(str, int)

``UnionOf(str, int)`` builds ``str | int`` on Python 3.10 and later, and ``Union[str, int]`` before.

MODULES
=======

One module of the package ``typing_compat`` holds the names that a Python version added.

``py3m5``
   ``List``, ``Dict``, ``Set``, ``Tuple``, ``Iterable``, ``Mapping``, ``Sequence``, ``Generator``, ``NamedTuple``,
   ``NewType``, ``Text``, ``AnyStr``, ``Pattern``, ``Match``, ``IO`` and the ``Supports*`` protocols.

``py3m6``
   ``ClassVar``, ``Type``, ``PathLike``, ``Container``, ``Sized``, ``AbstractSet``, ``MutableSet``, ``ItemsView``,
   ``KeysView``, ``ValuesView``, ``NoReturn`` and ``ByteString``.

``py3m7``
   ``ForwardRef``, ``OrderedDict``, ``Counter``, ``ChainMap``, ``Deque`` and ``DefaultDict``.

``py3m8``
   ``Literal``, ``Protocol``, ``TypedDict``, ``Final``, ``runtime_checkable``, ``get_args``, ``get_origin`` and
   ``SupportsIndex``.

``py3m9``
   The built-in generics and the classes of ``collections.abc``, such as ``Collection`` and ``Reversible``.

``py3m10``
   ``ParamSpec``, ``TypeGuard``, ``Concatenate``, ``Annotated``, ``TypeAlias``, ``EllipsisType``, ``UnionType`` and
   ``UnionOf``.

``py3m11``
   ``Self``, ``Never``, ``Required``, ``NotRequired``, ``LiteralString``, ``TypeVarTuple`` and ``Unpack``.

``py3m12``
   ``Hashable``, ``Buffer``, ``override`` and ``TypeIs``.

Each module also exports a flag ``PY3N_PLUS``, from ``PY35_PLUS`` to ``PY312_PLUS``.
``typing_compat.py`` holds the base names and the helpers ``is_optional``, ``is_list_like``, ``is_dict_like``,
``is_generator_like``, ``is_pathlike``, ``create_generic_alias``, ``is_generic``, ``is_typing_generic``,
``get_type_hints_compat``, ``get_never_type``, ``get_self_type`` and ``NoneType``.
``get_version_info()`` returns the library and Python versions and the supported features, and ``print_version_info()``
prints them.

INSTALLATION
============

::

   pip install .             # from a checkout of the repository
   pip install -e ".[dev]"   # the same, editable and with pytest, black and flake8

The metadata is in ``setup.cfg``, and ``setup.py`` only reads the version.
``setup.cfg`` still declares the placeholder console script ``your_command = your_package.module:function``.
The package is licensed under the MIT license.

EXIT STATUS
===========

typing-compat has no command, so it has no exit status.

DEVELOPMENT
===========

::

   make test       # pytest on tests/: one file per module, test_py3m5.py to test_py3m12.py, test_typing_compat.py
   make docs       # write man/typing-compat.7 and site/typing-compat/index.html from docs/typing-compat.rst
   make install    # man/typing-compat.7 into PREFIX/share/man/man7, PREFIX being ~/.local unless given

docs/typing-compat.rst is the one source of the man page and the site page; pandoc renders both with docs/man.lua and
docs/template.html.
A test fails when a committed page differs from what ``make docs`` would write.
``deploy.sh`` installs pytest, pytest-cov, black, flake8 and pyright, and runs pytest with coverage, pyright, black and
flake8.
typing-compat is a library, so it has no binary and no completions.
The tests of the modules fail on Python 3.9 and later for the reason given under DESCRIPTION, and the page test does
not import the package.

SEE ALSO
========

python3(1)
