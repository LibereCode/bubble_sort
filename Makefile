CC			?= gcc
CFLAGS		?= -O3

APP			?= bubble_sort
SRCDIR		?= src
SRC			?= src/$(APP).c
BUILD		?= build
TARGET		?= $(BUILD)/$(APP)

.PHONY: all run build clean slow

# ========= c =========

all: build

$(TARGET): $(SRC)
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -o $@ $<

build: $(TARGET)

run: $(TARGET)
	./$<

$(BUILD)/slow: $(SRC)
	@mkdir -p $(@D)
	$(CC) -O0 -o $@ $<

slow: $(BUILD)/slow
	./$<

clean:
	rm -rf $(BUILD)

# ======== js/ts =======

$(SRCDIR)/$(APP).js:
	bun run bubble_sort.js

$(SRCDIR)/$(APP).ts:
	bun run bubble_sort.ts

$(SRCDIR)/$(APP).js:
	node bubble_sort.js

$(SRCDIR)/$(APP).ts:
	node bubble_sort.ts

# ======== rust =======

$(SRCDIR)/main.rs:
	cargo run --release
