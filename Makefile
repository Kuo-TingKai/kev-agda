# Agda project: type-check all example modules (dependency order)
# Usage: make check  or  make

.PHONY: check clean

check: Base.agda Test.agda VecExample.agda Connectives.agda EqualityProofs.agda
	agda Base.agda
	agda Test.agda
	agda VecExample.agda
	agda Connectives.agda
	agda EqualityProofs.agda

all: check

clean:
	rm -f *.agdai
