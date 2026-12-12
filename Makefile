# Build the book: make  |  live preview: make watch  |  page previews: make png
TYPST = typst
# Kids' names from the gitignored .env (KIND1=…, KIND2=…), see .env.example
-include .env
KIND1 ?= Kind 1
KIND2 ?= Kind 2
FLAGS = --root . --font-path fonts --ignore-system-fonts --input kind1="$(KIND1)" --input kind2="$(KIND2)"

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
