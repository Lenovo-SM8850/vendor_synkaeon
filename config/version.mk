PRODUCT_VERSION_MAJOR = 17
PRODUCT_VERSION_MINOR = 0

# Increase SYNK Version with each major release.
SYNK_VERSION := 12.6
SYNK_BUILD_TYPE ?= Unofficial

# Internal version
LINEAGE_VERSION := Synkaeon-$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(shell date +%Y%m%d)-$(LINEAGE_BUILD)-$(SYNK_VERSION)-$(SYNK_BUILD_TYPE)

# Display version
LINEAGE_DISPLAY_VERSION := v$(SYNK_VERSION)-$(shell date +%Y%m%d)

# Synkaeon version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.synkaeon.build.version=$(LINEAGE_VERSION) \
    ro.synkaeon.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.synkaeon.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.modversion=$(SYNK_VERSION)
