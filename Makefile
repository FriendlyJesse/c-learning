CC       := gcc
CPPFLAGS :=
CFLAGS   := -std=c17 -Wall -Wextra -g -fsanitize=address,undefined
LDFLAGS  := -fsanitize=address,undefined
LDLIBS   :=

SRCS   := $(wildcard src/*.c)
OBJS   := $(SRCS:src/%.c=dist/%.o)
TARGET := dist/app

.DELETE_ON_ERROR:

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(LDFLAGS) $^ -o $@ $(LDLIBS)

dist/%.o: src/%.c Makefile | dist
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@

dist:
	mkdir -p dist

-include $(OBJS:.o=.d)

clean:
	rm -rf dist

.PHONY: all clean
