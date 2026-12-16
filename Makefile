CC			?= gcc
CFLAGS		?= -O3

APP			?= bubble_sort
SRCDIR		?= src
SRC			?= src/$(APP).c
BUILD		?= build
TARGET		?= $(BUILD)/$(APP)

.PHONY: all run clean

# ========= c =========

all: run

$(TARGET): $(SRC)
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -o $@ $<

run: $(TARGET)
	./$<

clean:
	rm -f $(BUILD)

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
