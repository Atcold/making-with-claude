PROJECTS = $(sort $(patsubst %/.latexmkrc,%,$(wildcard */.latexmkrc)))
# Short keys, one 'key project' line each in .keys, as in p's list
KEYS    = $(shell awk '{print $$1}' .keys)

.DEFAULT_GOAL := help

# The project is the word after the command, make build garden or make build sp. Every
# word is also a goal, so each project and each key is a target: alone, make sp, it builds;
# after a command, it does nothing.
WORD   := $(firstword $(filter $(PROJECTS) $(KEYS),$(MAKECMDGOALS)))
PROJECT := $(or $(filter $(WORD),$(PROJECTS)),$(shell awk -v k='$(WORD)' '$$1 == k {print $$2}' .keys))
ifeq ($(filter build open clean send list help,$(MAKECMDGOALS)),)
$(PROJECTS) $(KEYS): build
else
$(PROJECTS) $(KEYS): ; @:
endif

# A word that is neither a command nor a project is a mistyped project.
UNKNOWN = $(filter-out build open clean send list help $(PROJECTS) $(KEYS),$(MAKECMDGOALS))
ifneq ($(UNKNOWN),)
  $(error No project called $(UNKNOWN): it is one of: $(PROJECTS))
endif

# Every command but help and list works on one project.
ifneq ($(filter-out help list $(PROJECTS) $(KEYS),$(MAKECMDGOALS)),)
  ifeq ($(PROJECT),)
    $(error No project: add one, make <command> <project>, from: $(PROJECTS))
  endif
endif

build:
	cd $(PROJECT) && latexmk

open: build
	open -a Skim $(PROJECT)/build/$(PROJECT).pdf

# The Boox reads from Dropbox: Review/ is what I am still annotating.
send: build
	cp $(PROJECT)/build/$(PROJECT).pdf ~/Dropbox/Boox/Review/$(PROJECT).pdf

clean:
	cd $(PROJECT) && latexmk -C

list:
	@for l in $(PROJECTS); do \
	  k=$$(awk -v l=$$l '$$2 == l {print "[" $$1 "]"}' .keys); printf '%-7s%s\n' "$$k" $$l; \
	done

# Bold and cyan only on a terminal, so piped help stays plain text.
help:
	@if [ -t 1 ]; then b=$$(tput bold); c=$$(tput setaf 6); n=$$(tput sgr0); fi; \
	printf "$${b}<project>$${n}                  one of $${c}make list$${n}, by name or [key]\n\n"; \
	printf "$${c}make build$${n} $${b}<project>$${n}       build the PDF, <project>/build/<project>.pdf\n"; \
	printf "$${c}make$${n} $${b}<project>$${n}             the same\n"; \
	printf "$${c}make open$${n} $${b}<project>$${n}        build it, then open it in Skim\n"; \
	printf "$${c}make send$${n} $${b}<project>$${n}        build it, then copy it to Dropbox Boox Review\n"; \
	printf "$${c}make clean$${n} $${b}<project>$${n}       remove its build/ files\n\n"; \
	printf "$${c}make list$${n}                 the projects\n"; \
	printf "$${c}make help$${n}                 this list; also plain make\n"

.PHONY: build open clean list help
