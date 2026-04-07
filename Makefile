WATCHER=$(shell which watcher)

all:
	@echo "build"
	@echo "compile"
	@echo "watch"
	@echo "view"
	@echo "fmt"

build:
	typst compile woodshop-rules.typ woodshop-rules.pdf

compile: fmt build

watch:
	@#https://github.com/breadleaf/watcher-cli
	$(WATCHER) -files "woodshop-rules.typ" -command "make compile"

view:
	@#https://pypi.org/project/grip/
	grip README.md 8000

fmt:
	@#https://github.com/Enter-tainer/typstyle
	typstyle -i woodshop-rules.typ
