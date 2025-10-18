SHELL := /bin/bash

all: README.md

README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo >> README.md
	@echo "**make run at (IST):** $$(TZ=Asia/Kolkata date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@echo >> README.md
	@echo "**number of lines in guessinggame.sh:** $$(wc -l < guessinggame.sh)" >> README.md
	@echo >> README.md
	@echo "Run with: \`bash guessinggame.sh\`" >> README.md

clean:
	@rm -f README.md

.PHONY: all clean
