THEOS ?= /opt/theos
TARGET := iphone:clang:9.2:7.0
ARCHS := armv7 arm64
include $(THEOS)/makefiles/common.mk
TWEAK_NAME := FUTOffline
FUTOffline_FILES := Tweak.xm FUTIcebreakerProtocol.m
FUTOffline_FRAMEWORKS := Foundation
FUTOffline_CFLAGS := -fno-objc-arc
include $(THEOS_MAKE_PATH)/tweak.mk
