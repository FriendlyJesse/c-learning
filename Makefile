CC     := gcc
CFLAGS := -std=c17 -Wall -Wextra -g
SRCS   := $(wildcard src/*.c)
OBJS   := $(SRCS:src/%.c=dist/%.o)
TARGET := dist/app

build: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $@

dist/%.o: src/%.c | dist
	$(CC) $(CFLAGS) -MMD -c $< -o $@

dist:
	mkdir -p dist

-include $(OBJS:.o=.d)

clean:
	rm -rf dist

.PHONY: build clean