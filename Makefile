GREEN=\033[1;38;5;156m
PURPLE=\033[1;38;5;171m
YELLOW=\033[1;38;5;11m
BLUE=\033[38;5;111m
CYAN=\033[1;36m
GREY=\033[38;5;243m
RESET=\033[0m


help:
	

	@echo "\n$(PURPLE)━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(RESET)"
	@echo "$(GREEN)        RAG PROJECT HELP$(RESET)"
	@echo "$(PURPLE)━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(RESET)"
	@echo "\n\n"

	
	@echo "$(GREY)━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(RESET)"
	@echo "$(YELLOW)            make install$(RESET)"
	@echo "--------------------"
	@echo "$(BLUE)WHY:$(RESET)"
	@echo "  You need a separate safe Python environment for this project."
	@echo ""
	@echo "$(BLUE)WHAT IT DOES:$(RESET)"
	@echo "  $(CYAN)-$(RESET) Creates a virtual environment (venv)"
	@echo "  $(CYAN)-$(RESET) Updates pip in that venv (not system pip)"
	@echo "  $(CYAN)-$(RESET) Installs flake8 (code checker)"
	@echo "  $(CYAN)-$(RESET) Installs mypy (type checker)"
	@echo "  $(CYAN)-$(RESET) Keeps everything isolated from system Python"
	@echo ""
	@echo "$(BLUE)HOW TO USE:$(RESET)"
	@echo "  Run: $(GREEN)make install$(RESET)"
	@echo ""
	@echo "$(BLUE)WHEN TO USE:$(RESET)"
	@echo "  - First time you clone the project"
	@echo "  - After deleting venv"
	@echo ""
	@echo "$(GREEN)✔ Result: clean isolated Python environment$(RESET)"
	@echo "$(GREY)━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(RESET)"

	@echo "\n\n\n\n"

	@echo "$(GREY)━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(RESET)"
	@echo "$(YELLOW)              Virtual environment (venv)$(RESET)"
	@echo "--------------------"
	@echo "$(BLUE)WHY:$(RESET)"
	@echo "  Different projects need different libraries."
	@echo ""
	@echo "$(BLUE)WHAT IT IS:$(RESET)"
	@echo "  A separate Python space for this project only."
	@echo ""
	@echo "$(BLUE)HOW TO USE:$(RESET)"
	@echo "  Activate: $(CYAN)source venv/bin/activate$(RESET)"
	@echo "  Deactivate: $(CYAN)deactivate$(RESET)"
	@echo ""
	@echo "$(BLUE)WHEN TO USE:$(RESET)"
	@echo "  - Activate before working on project"
	@echo "  - Always use it when coding or testing"
	@echo "$(GREY)━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(RESET)"

	@echo "\n\n\n\n"

	@echo "$(GREY)YO━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━YO━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(YELLOW)YO$(RESET)"
	@echo "$(GREEN)TIP:$(RESET)\nStep 1: Always run $(YELLOW)make install.$(RESET)\nStep 2: activate the $(YELLOW)Virtual environment (venv)."
	@echo "$(GREY)BY━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━BY━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$(YELLOW)BY$(RESET)"

	@echo "\n\n\n\n"

install:
	@echo "$(PURPLE)Creating virtual environment...$(RESET)"
	@python3 -m venv venv

	@echo "$(PURPLE)Upgrading pip inside venv...$(RESET)"
	@venv/bin/python3 -m pip install --upgrade pip

	@echo "$(PURPLE)Installing dependencies in venv...$(RESET)"
	@venv/bin/pip install flake8 mypy

	@echo "$(GREEN)✔ Environment ready (venv + tools installed)$(RESET)"



run:
	@echo "$(PURPLE)🚀 Starting RAG simulation...$(RESET)"
	@echo "$(CYAN)📄 Map: $(MAP) $(RESET)"
	@echo "-----------------------------------"
	@python3 main.py $(MAP)
	@echo "-----------------------------------"
	@echo "$(GREEN)✅ Simulation finished$(RESET)"


clean:
	@echo "$(PURPLE)Cleaning project...$(RESET)"

	
	@rm -rf __pycache__
	@rm -rf src/__pycache__
	@rm -rf .pytest_cache
	@rm -rf .mypy_cache
	@rm -f *.pyc
	@rm -f src/*.pyc

	@echo "$(GREEN)✔ Clean done: removed pycache, pytest, and mypy caches$(RESET)"


lint:
	
	@echo "$(CYAN)🧪 Running code quality checks...$(RESET)"
	@venv/bin/flake8 . --exclude=venv
	@venv/bin/mypy . --exclude=venv \
		--warn-return-any \
		--warn-unused-ignores \
		--ignore-missing-imports \
		--disallow-untyped-defs \
		--check-untyped-defs
	@echo "$(GREEN)✅ Lint finished$(RESET)"

debug:
	@echo "$(PURPLE)🐛 Starting debug mode (pdb)...$(RESET)"
	@echo "$(BLUE)📄 Map: $(MAP)$(RESET)"
	@echo "$(GREY)-----------------------------------$(RESET)"
	@python3 -m pdb main.py $(MAP)
	@echo "$(GREY)-----------------------------------$(RESET)"
	@echo "$(GREEN)✅ Debug session ended$(RESET)"


.PHONY: run clean lint debug install help
