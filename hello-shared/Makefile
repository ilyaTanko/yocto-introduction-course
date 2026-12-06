CROSS_COMPILE ?= aarch64-linux-
CC := $(CROSS_COMPILE)gcc
READELF := $(CROSS_COMPILE)readelf

CFLAGS ?= -O2 -g
WARNINGS := -Wall -Wextra -Wpedantic

BUILD_DIR := build
TARGET := $(BUILD_DIR)/hello
LIBRARY := $(BUILD_DIR)/libmessage.so
OBJECTS := $(BUILD_DIR)/main.o $(BUILD_DIR)/message.o

.PHONY: all clean inspect

all: $(TARGET) $(LIBRARY)

$(TARGET): $(BUILD_DIR)/main.o $(LIBRARY)
	$(CC) $(LDFLAGS) -o $@ $(BUILD_DIR)/main.o -L$(BUILD_DIR) -lmessage -Wl,-rpath,'$$ORIGIN' $(LDLIBS)

$(LIBRARY): $(BUILD_DIR)/message.o
	$(CC) $(LDFLAGS) -shared -Wl,-soname,$(notdir $(LIBRARY)) -o $@ $^ $(LDLIBS)

$(BUILD_DIR):
	mkdir -p $@

$(OBJECTS): | $(BUILD_DIR)

$(BUILD_DIR)/main.o: main.c message.h
	$(CC) $(CPPFLAGS) $(CFLAGS) $(WARNINGS) -c -o $@ $<

$(BUILD_DIR)/message.o: message.c message.h
	$(CC) $(CPPFLAGS) $(CFLAGS) $(WARNINGS) -fPIC -c -o $@ $<

inspect: all
	file $(TARGET) $(LIBRARY)
	$(READELF) -d $(TARGET)

clean:
	$(RM) -r $(BUILD_DIR)
