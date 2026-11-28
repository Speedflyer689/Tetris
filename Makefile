CC ?= cc
CFLAGS ?= -Wall -Wextra -Wpedantic
FORMATTER ?= clang-format

TARGET := tetris.out
SOURCES := src/main.c src/tetris.c
HEADERS := src/conio.h src/tetris.h

.PHONY: all clean format format-check

all: $(TARGET)

$(TARGET): $(SOURCES) $(HEADERS)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) $(SOURCES) -o $@ $(LDLIBS)

format:
	$(FORMATTER) -i $(SOURCES) $(HEADERS)

format-check:
	$(FORMATTER) --dry-run --Werror $(SOURCES) $(HEADERS)

clean:
	rm -f $(TARGET)
