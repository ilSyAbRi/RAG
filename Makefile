GREEN=\033[1;38;5;156m
PURPLE=\033[1;38;5;171m
YELLOW=\033[1;38;5;11m
BLUE=\033[38;5;111m
CYAN=\033[1;36m
GREY=\033[38;5;243m
RESET=\033[0m

ARGS ?= --help
EXCLUDE_DIRS = .venv,venv,school_file,data,.git,__pycache__
MYPY_EXCLUDE = (\.venv|venv|school_file|data)

help:
	@echo "\n$(PURPLE)━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(RESET)"
	@echo "$(GREEN)        RAG PROJECT HELP$(RESET)"
	@echo "$(PURPLE)━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(RESET)\n"
	@echo "$(YELLOW)  make install$(RESET)      - Install dependencies with uv (uv sync)"
	@echo "$(YELLOW)  make run$(RESET)          - Run CLI (pass ARGS=\"...\", default: --help)"
	@echo "$(YELLOW)  make debug$(RESET)        - Run CLI in pdb debugger (pass ARGS=\"...\")"
	@echo "$(YELLOW)  make lint$(RESET)         - Run flake8 and mypy checks"
	@echo "$(YELLOW)  make lint-strict$(RESET)  - Run flake8 and mypy --strict"
	@echo "$(YELLOW)  make clean$(RESET)        - Remove Python, pytest, and mypy caches\n"
	@echo "$(BLUE)Examples:$(RESET)"
	@echo "  $(CYAN)make install$(RESET)"
	@echo "  $(CYAN)make run ARGS=\"index --max_chunk_size 2000\"$(RESET)"
	@echo "  $(CYAN)make lint$(RESET)\n"

install:
	@echo "$(PURPLE)Installing dependencies with uv...$(RESET)"
	@uv sync
	@echo "$(GREEN)✔ Environment ready (.venv synced)$(RESET)"

run:
	@echo "$(PURPLE)🚀 Running RAG CLI ($(ARGS))...$(RESET)"
	@echo "-----------------------------------"
	@uv run python -m src $(ARGS)
	@echo "-----------------------------------"
	@echo "$(GREEN)✅ Execution finished$(RESET)"

debug:
	@echo "$(PURPLE)🐛 Starting debug mode (pdb)...$(RESET)"
	@echo "$(GREY)-----------------------------------$(RESET)"
	@uv run python -m pdb -m src $(ARGS)
	@echo "$(GREY)-----------------------------------$(RESET)"
	@echo "$(GREEN)✅ Debug session ended$(RESET)"

clean:
	@echo "$(PURPLE)Cleaning project caches...$(RESET)"
	@rm -rf __pycache__ src/__pycache__ .pytest_cache .mypy_cache
	@rm -f *.pyc src/*.pyc
	@echo "$(GREEN)✔ Clean done$(RESET)"

lint:
	@echo "$(CYAN)🧪 Running code quality checks...$(RESET)"
	@uv run flake8 . --exclude=$(EXCLUDE_DIRS)
	@uv run mypy . --exclude '$(MYPY_EXCLUDE)' \
		--warn-return-any \
		--warn-unused-ignores \
		--ignore-missing-imports \
		--disallow-untyped-defs \
		--check-untyped-defs
	@echo "$(GREEN)✅ Lint finished$(RESET)"

lint-strict:
	@echo "$(CYAN)🧪 Running strict code quality checks...$(RESET)"
	@uv run flake8 . --exclude=$(EXCLUDE_DIRS)
	@uv run mypy . --exclude '$(MYPY_EXCLUDE)' --strict
	@echo "$(GREEN)✅ Strict lint finished$(RESET)"

.PHONY: help install run debug clean lint lint-strict
