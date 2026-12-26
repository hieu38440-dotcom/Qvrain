ARCHS = arm64
TARGET = iphone:clang:latest:15.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = QuantVRainDrops

QuantVRainDrops_FILES = Tweak.x RainDrops.mm RenderHook.mm
QuantVRainDrops_FRAMEWORKS = Foundation Metal
QuantVRainDrops_CFLAGS = -fobjc-arc
QuantVRainDrops_CCFLAGS = -std=c++17
QuantVRainDrops_INSTALL_PATH = /Library/MobileSubstrate/DynamicLibraries

include $(THEOS_MAKE_PATH)/tweak.mk
