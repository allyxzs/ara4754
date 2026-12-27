CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4754-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4754 demo
grafico:
	./bin/ara4754 grafico assets/grafico.svg
serve:
	./bin/ara4754 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4754 demo
	./bin/ara4754 grafico /tmp/ara4754-grafico.svg
	diff assets/grafico.svg /tmp/ara4754-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4754-bin
clean:
	rm -f bin/ara4754-bin
