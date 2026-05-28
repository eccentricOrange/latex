ROOT_DIR := $(shell pwd)
OUT_DIR := $(ROOT_DIR)/out
BUILD_DIR := $(ROOT_DIR)/build
MAIN := src/main.tex

all:
	@mkdir -p $(OUT_DIR) $(BUILD_DIR)
	latexmk -cd -pdf -outdir=$(OUT_DIR) -auxdir=$(BUILD_DIR) $(MAIN)

clean:
	latexmk -cd -C -outdir=$(OUT_DIR) -auxdir=$(BUILD_DIR) $(MAIN)
	rm -rf $(OUT_DIR)/* $(BUILD_DIR)/*

.PHONY: all clean