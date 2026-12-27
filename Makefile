CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5123-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5123 demo
grafico:
	./bin/ara5123 grafico assets/grafico.svg
serve:
	./bin/ara5123 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5123 demo
	./bin/ara5123 grafico /tmp/ara5123-grafico.svg
	diff assets/grafico.svg /tmp/ara5123-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5123-bin
clean:
	rm -f bin/ara5123-bin
