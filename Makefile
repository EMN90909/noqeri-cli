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
	$(NOQERI) build-exe src/cli.noqeri --target $(TARGET) --output $(DIST)/noqeri

release: build package

install: build
	install -Dm755 $(DIST)/noqeri $(PREFIX)/bin/noqeri

package:
	mkdir -p $(DIST)
	node host/noqeri-cli.mjs pack . --out $(DIST)/noqeri-cli-0.3.0.ndl

clean:
	rm -rf $(DIST)
