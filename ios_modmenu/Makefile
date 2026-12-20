TARGET := iphone:clang:latest:13.0
ARCHS = arm64
INSTALL_TARGET_PROCESSES = FreeFire

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = FFModMenu

FFModMenu_FILES = src/Menu.mm src/Hooks.mm
FFModMenu_CFLAGS = -fobjc-arc -Isrc
FFModMenu_FRAMEWORKS = UIKit Foundation
FFModMenu_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk
