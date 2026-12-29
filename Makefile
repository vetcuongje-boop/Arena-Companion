TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = ResForce
ResForce_FILES = Tweak.xm
ResForce_FRAMEWORKS = UIKit QuartzCore
ResForce_CFLAGS = -fobjc-arc -Wno-error

include $(THEOS_MAKE_PATH)/tweak.mk

BUNDLE_NAME = ResForcePrefs
ResForcePrefs_FILES = ResForcePrefs/ResForcePrefs.mm
ResForcePrefs_FRAMEWORKS = Preferences UIKit
ResForcePrefs_INSTALL_PATH = /Library/PreferenceBundles
ResForcePrefs_CFLAGS = -fobjc-arc -Wno-error

include $(THEOS_MAKE_PATH)/bundle.mk
