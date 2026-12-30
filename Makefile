SHELL := /bin/bash

.PHONY: help validate check.lua package.vscode package.firefox zip.jetbrains-ui gen.iterm check.palette clean install install.herdr install-hook

LUAC ?= luac

help:
	@echo "Guttenbergovitz Theme - Build, Validation & Install"
	@echo ""
	@echo "Validation:"
	@echo "  validate           - Validate color consistency across all themes"
	@echo "  check.lua          - Check Lua syntax of the Neovim theme"
	@echo "  check.palette      - Validate theme files use allowed palette"
	@echo ""
	@echo "Build:"
	@echo "  package.vscode     - Package VS Code theme (.vsix)"
	@echo "  package.firefox    - Package Firefox themes (.xpi)"
	@echo "  zip.jetbrains-ui   - Zip JetBrains UI theme plugin"
	@echo "  gen.iterm          - Generate iTerm .itermcolors from palette"
	@echo ""
	@echo "Install:"
	@echo "  install            - Run interactive CLI installer for editors/terminals"
	@echo "  install.herdr      - Install/switch Herdr theme (dark|light|royal|como|como-monochrome|monochrome|light-monochrome|royal-monochrome via VARIANT=)"
	@echo "  install-hook       - Install git pre-commit hook for auto-validation"
	@echo ""
	@echo "Maintenance:"
	@echo "  clean              - Remove temporary build artifacts"

validate:
	@echo "Running consistency validation..."
	@python3 scripts/validate_consistency.py

check.lua:
	@echo "Checking Lua syntax..."
	@find . -name '*.lua' -not -path './.git/*' -print0 | xargs -0 -n1 $(LUAC) -p

package.vscode:
	cd vscode && npm install && npm run package

package.firefox:
	cd firefox/dark && zip -r ../guttenbergovitz-dark.xpi manifest.json
	cd firefox/light && zip -r ../guttenbergovitz-light.xpi manifest.json
	cd firefox/royal && zip -r ../guttenbergovitz-royal.xpi manifest.json
	cd firefox/como && zip -r ../guttenbergovitz-como.xpi manifest.json
	cd firefox/como-monochrome && zip -r ../guttenbergovitz-como-monochrome.xpi manifest.json
	cd firefox/monochrome && zip -r ../guttenbergovitz-monochrome.xpi manifest.json
	cd firefox/light-monochrome && zip -r ../guttenbergovitz-light-monochrome.xpi manifest.json
	cd firefox/royal-monochrome && zip -r ../guttenbergovitz-royal-monochrome.xpi manifest.json
	@echo "Created: firefox/guttenbergovitz-{dark,light,royal,como,como-monochrome,monochrome,light-monochrome,royal-monochrome}.xpi"

zip.jetbrains-ui:
	cp jetbrains/*.icls jetbrains/ui-theme/resources/
	rm -f jetbrains/ui-theme/guttenbergovitz-ui-theme.jar
	cd jetbrains/ui-theme/resources && zip -qr ../guttenbergovitz-ui-theme.jar .
	rm -f jetbrains/ui-theme/resources/*.icls
	rm -rf jetbrains/ui-theme/.dist
	rm -f jetbrains/ui-theme/guttenbergovitz-ui-theme.zip
	mkdir -p jetbrains/ui-theme/.dist/guttenbergovitz-ui-theme/lib
	cp jetbrains/ui-theme/guttenbergovitz-ui-theme.jar jetbrains/ui-theme/.dist/guttenbergovitz-ui-theme/lib/
	cd jetbrains/ui-theme/.dist && zip -qr ../guttenbergovitz-ui-theme.zip guttenbergovitz-ui-theme
	rm -rf jetbrains/ui-theme/.dist
	@echo "Created: jetbrains/ui-theme/guttenbergovitz-ui-theme.zip (Marketplace distribution)"
	@echo "         jetbrains/ui-theme/guttenbergovitz-ui-theme.jar (install from disk)"

gen.iterm:
	python3 scripts/generate_themes.py

check.palette:
	python3 scripts/check_palette.py

install:
	@python3 scripts/install_theme.py

install.herdr:
	@python3 scripts/install_theme.py herdr $(if $(VARIANT),$(VARIANT),dark)

install-hook:
	@echo "Installing git pre-commit hook..."
	@mkdir -p .git/hooks
	@printf '#!/bin/bash\necho "🎨 Validating theme consistency..."\nmake validate && make check.palette && make check.lua\nif [ $$? -ne 0 ]; then\n  echo "❌ Error: Theme validation failed. Commit aborted."\n  exit 1\nfi\n' > .git/hooks/pre-commit
	@chmod +x .git/hooks/pre-commit
	@echo "Git pre-commit hook installed successfully!"

clean:
	@find . -name "*.zip" -maxdepth 3 -print -delete
	@find . -name ".DS_Store" -print -delete
