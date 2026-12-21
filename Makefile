CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3209-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3209 demo
grafico:
	./bin/ara3209 grafico assets/grafico.svg
serve:
	./bin/ara3209 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3209 demo
	./bin/ara3209 grafico /tmp/ara3209-grafico.svg
	diff assets/grafico.svg /tmp/ara3209-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3209-bin
clean:
	rm -f bin/ara3209-bin
