NOQERI ?= noqeri
TARGET ?= native
PREFIX ?= /usr/local
DIST ?= dist

.PHONY: all check build release install package clean

all: build

check:
	$(NOQERI) check src/cli.noqeri

build: check
	mkdir -p $(DIST)
	$(NOQERI) build-exe src/cli.noqeri --target $(TARGET) --output $(DIST)/cli

release: build package

install: build
	install -Dm755 $(DIST)/cli $(PREFIX)/bin/cli

package:
	mkdir -p $(DIST)
	node host/noqeri-cli.mjs pack . --out $(DIST)/cli-0.3.0.stash

clean:
	rm -rf $(DIST)
