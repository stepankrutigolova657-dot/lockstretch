TARGET := iphone:clang:latest:7.0
ARCHS = armv7

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = lockstretch
lockstretch_FILES = Tweak.xm
lockstretch_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
