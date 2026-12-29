CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6010-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6010 demo
grafico:
	./bin/ara6010 grafico assets/grafico.svg
serve:
	./bin/ara6010 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6010 demo
	./bin/ara6010 grafico /tmp/ara6010-grafico.svg
	diff assets/grafico.svg /tmp/ara6010-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6010-bin
clean:
	rm -f bin/ara6010-bin
