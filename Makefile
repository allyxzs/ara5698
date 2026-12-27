CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5698-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5698 demo
grafico:
	./bin/ara5698 grafico assets/grafico.svg
serve:
	./bin/ara5698 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5698 demo
	./bin/ara5698 grafico /tmp/ara5698-grafico.svg
	diff assets/grafico.svg /tmp/ara5698-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5698-bin
clean:
	rm -f bin/ara5698-bin
