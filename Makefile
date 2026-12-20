ARCHS = armv7
TARGET = iphone:clang:latest:9.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = lockstretch
lockstretch_FILES = Tweak.xm
lockstretch_FRAMEWORKS = UIKit
lockstretch_LDFLAGS = -Wl,-segalign,4000

include $(THEOS_MAKE_FINAL)/tweak.mk
