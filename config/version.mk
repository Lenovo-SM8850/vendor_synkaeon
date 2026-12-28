PRODUCT_VERSION_MAJOR = 17
PRODUCT_VERSION_MINOR = 0

# Increase the Synkaeon version with each major release.
SYNK_VERSION_BASE := 1.0
SYNK_BUILD_TYPE ?= Unofficial

ifeq ($(SYNK_BUILD_TYPE),Official)
else ifeq ($(SYNK_BUILD_TYPE),Unofficial)
else
$(error SYNK_BUILD_TYPE must be Official or Unofficial. Current value: $(SYNK_BUILD_TYPE))
endif

ifeq ($(WITH_GMS),true)
SYNK_VERSION := $(SYNK_VERSION_BASE)
else
SYNK_VERSION := $(SYNK_VERSION_BASE)-Vanilla
endif

# Internal version
LINEAGE_VERSION := Synkaeon-$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(shell date +%Y%m%d)-$(LINEAGE_BUILD)-$(SYNK_VERSION)-$(SYNK_BUILD_TYPE)

# Display version
LINEAGE_DISPLAY_VERSION := v$(SYNK_VERSION)-$(shell date +%Y%m%d)

# Synkaeon version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.synkaeon.build.type=$(SYNK_BUILD_TYPE) \
    ro.synkaeon.build.version=$(LINEAGE_VERSION) \
    ro.synkaeon.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.synkaeon.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.modversion=$(SYNK_VERSION)
