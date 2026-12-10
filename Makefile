
# raylib Makefile - MSYS2 UCRT64 configuration

.PHONY: all clean

# Project settings
PROJECT_NAME ?= game
RAYLIB_PATH ?= C:/msys64/ucrt64
RAYLIB_RELEASE_PATH ?= $(RAYLIB_PATH)/lib

# Compiler settings
CC = g++
MAKE = mingw32-make

# Platform
PLATFORM ?= PLATFORM_DESKTOP
PLATFORM_OS = WINDOWS

# Build mode
BUILD_MODE ?= RELEASE

# Compiler flags
CFLAGS += -Wall -std=c++14 -D_DEFAULT_SOURCE -Wno-missing-braces

ifeq ($(BUILD_MODE),DEBUG)
    CFLAGS += -g -O0
else
    CFLAGS += -s -O1
endif

# Raylib headers
INCLUDE_PATHS = -I. -I$(RAYLIB_PATH)/include

# Raylib libraries
LDFLAGS = -L$(RAYLIB_PATH)/lib

LDLIBS = -lraylib -lopengl32 -lgdi32 -lwinmm

# Source files
OBJS ?= src/main.cpp

# Build target
all: $(PROJECT_NAME).exe

$(PROJECT_NAME).exe: $(OBJS) Makefile
	$(CC) -o $(PROJECT_NAME).exe $(OBJS) $(CFLAGS) $(INCLUDE_PATHS) $(LDFLAGS) $(LDLIBS) -D$(PLATFORM)

# Clean
clean:
	rm -f *.exe *.o
