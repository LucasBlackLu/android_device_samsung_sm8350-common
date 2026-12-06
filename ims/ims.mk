#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Open-source IMS (VoLTE/VoNR) using krazey's Android 17
# ImsStack/ImsMedia/CarrierSettings forks in Android 16 compatibility mode.
# Mirrors hardware/lineage/generic-ims (lineage-24.0).
#
# Only active when the forks are synced (local manifest ims.xml), so the tree
# still builds without them. AOSP's own ImsMedia has no sepolicy/ directory,
# which is how the krazey ImsMedia is told apart.

ifneq ($(and $(wildcard packages/modules/ImsStack/java/Android.bp),$(wildcard packages/modules/ImsMedia/sepolicy/system_ext/private/imsmedia.te),$(wildcard packages/apps/CarrierSettings/carrier_settings.mk)),)

# ImsMedia (RTP/RTCP + AMR/AMR-WB), CarrierSettings (IMS carrier data)
$(call inherit-product, packages/modules/ImsMedia/imsmedia.mk)
$(call inherit-product, packages/apps/CarrierSettings/carrier_settings.mk)

# ImsStack (SIP/IMS, ImsService), IWLAN (ePDG) and QNS
PRODUCT_PACKAGES += \
    ImsStack \
    Iwlan \
    QualifiedNetworksService

# Overlays
PRODUCT_PACKAGES += \
    FrameworkResOverlayImsStack \
    ImsStackOverlaySm8350 \
    TelephonyOverlayImsStack

endif
