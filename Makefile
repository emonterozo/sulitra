.PHONY: quality_check format analyze test

quality_check: format analyze test

format:
	dart format --output=none --set-exit-if-changed .

analyze:
	flutter analyze

test:
	flutter test

generate:
	dart run build_runner build