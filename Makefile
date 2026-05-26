.POSIX:
.ONESHELL:

SHELL = /bin/sh
.SHELLFLAGS = -eu -c

SUBTREES = \
	   dwm \
	   dmenu \
	   st

.PHONY: all clean install

clean:
	for dir in $(SUBTREES); do
		printf '\n==> Cleaning %s\n' "$$dir"
		$(MAKE) -C "$$dir" clean
	done

install:
	for dir in $(SUBTREES); do
		printf '\n==> Installing %s\n' "$$dir"
		$(MAKE) -C "$$dir" install
	done

all: clean install
