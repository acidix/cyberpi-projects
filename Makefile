# Build the book: make  |  live preview: make watch  |  page previews: make png
TYPST = typst
FLAGS = --root . --font-path fonts --ignore-system-fonts

.PHONY: all assets pdf watch png clean
all: pdf

node_modules: package.json
	npm install
	@touch node_modules

assets: node_modules
	node tools/build-assets.mjs

pdf: assets
	$(TYPST) compile $(FLAGS) book/main.typ build/buch.pdf

watch: assets
	$(TYPST) watch $(FLAGS) book/main.typ build/buch.pdf

png: assets
	mkdir -p build/vorschau
	$(TYPST) compile $(FLAGS) --ppi 110 book/main.typ "build/vorschau/seite-{0p}.png"

clean:
	rm -rf build
