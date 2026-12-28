PROJECT_FILE ?= project.toml

override _get = $(shell tomlq -r "$(1)" "$(PROJECT_FILE)")


.PHONY: all readme package

all: package

readme: ASSETS_DIR := $(call _get,.project.dirs.assets)

readme: override _STATE_DIR := $(ASSETS_DIR)/state
readme: override _README_FILE_1 := $(call _get,.project.\"readme-files\"[1])

readme:
	@mdstrip "$(call _get,.project.\"readme-files\"[0])" \
	"$(_STATE_DIR)/$(_README_FILE_1)"

	@cd "$(_STATE_DIR)" && \
	for readme_file in $(call _get,.project.\"readme-files\"[2:][]); do \
		cp "$(_README_FILE_1)" "$$readme_file"; \
	done


package: PROJECT_NAME := $(call _get,.project.name)
package: VERSION := $(call _get,.project.version)

package: PACKS_DIR := $(call _get,.project.dirs.packs)
package: SRC_DIR := $(call _get,.project.dirs.src)

package:
	@minizip -o -f "$(PACKS_DIR)/$(PROJECT_NAME)-$(VERSION).zip" "$(SRC_DIR)"
