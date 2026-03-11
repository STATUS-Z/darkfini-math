.PHONY: gate readme lean discovery clean

# `make gate` regenerates the whole gate table.
# `make gate F-001` checks a single row.
gate:
	python3 verify/harness.py $(filter-out $@,$(MAKECMDGOALS))

# The README is a view of the gate. Regenerating it is part of the build.
readme:
	python3 tools/build_registry.py
	python3 tools/build_readme.py

lean:
	python3 verify/lean_bridge.py

discovery:
	python3 discovery/enumerate.py 2

clean:
	rm -f gates/status.json

# Allow `make gate F-001` without make treating F-001 as a target.
%:
	@:
