# python writes no bytecode into the checkout, so make docs and make test leave the tree clean
export PYTHONDONTWRITEBYTECODE = 1

PREFIX ?= $(HOME)/.local
MAN7DIR ?= $(PREFIX)/share/man/man7
# The recipes read these paths from the environment, so a path is never part of a command's text
export PREFIX MAN7DIR

# A library has no binary and no completions: its man page, section 7, is all that is installed.
install: man/typing-compat.7
	install -Dm644 man/typing-compat.7 "$$MAN7DIR/typing-compat.7"
	! command -v makewhatis >/dev/null || makewhatis "$$PREFIX/share/man"

# Writes man/typing-compat.7 and site/typing-compat/index.html; pandoc renders both from docs/typing-compat.rst.
docs:
	TYPING_COMPAT_WRITE_DOCS=1 python3 -m pytest -q tests/test_pages.py

TESTS ?= tests
test:
	python3 -m pytest -q $(TESTS)

.PHONY: install docs test
