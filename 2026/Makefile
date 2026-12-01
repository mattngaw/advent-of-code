REPO_ROOT := $(abspath ..)
OPAM_RUN  := $(if $(wildcard $(REPO_ROOT)/_opam),opam exec --switch=$(REPO_ROOT) -- ,)
DUNE      := $(OPAM_RUN)dune

RUN_ARGS :=
ifdef EXAMPLE
RUN_ARGS += --example
endif
ifdef PART
RUN_ARGS += --part $(PART)
endif
ifdef INPUT
RUN_ARGS += --input $(INPUT)
endif

.PHONY: build test fmt fmt-check run all list new fetch utop clean

build:
	$(DUNE) build

test:
	$(DUNE) runtest

fmt:
	$(DUNE) fmt

fmt-check:
	$(DUNE) build @fmt

run:
ifndef DAY
	$(error Specify DAY=<n>, e.g. make run DAY=1 [EXAMPLE=1] [PART=1])
endif
	$(DUNE) exec -- aoc $(DAY) $(RUN_ARGS)

all:
	$(DUNE) exec -- aoc --all $(RUN_ARGS)

list:
	$(DUNE) exec -- aoc --list

new:
ifndef DAY
	$(error Specify DAY=<n>, e.g. make new DAY=1)
endif
	./scripts/new-day $(DAY)

fetch:
ifndef DAY
	$(error Specify DAY=<n>, e.g. make fetch DAY=1)
endif
	./scripts/fetch-input $(DAY)

utop:
	$(DUNE) utop lib

clean:
	$(DUNE) clean
