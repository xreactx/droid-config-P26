# These and other macros are documented in ../droid-configs-device/droid-configs.inc
# Feel free to cleanup this file by removing comments, once you have memorised them ;)

%define device P26
%define vendor xelex

%define vendor_pretty Zinwa
%define device_pretty P26

# Community HW adaptations need this
%define community_adaptation 1

# Pixel ratio 1.0 was originally jolla phone with 245ppi, and the devices
# should roughly have their ppi compared to that. Large displays can use
# bigger ratio if seen fit. Values are with 0.25 increments.
# 1440x1440 on 4.5" is ~453 ppi, same density class as Xperia 10 (1.75)
%define pixel_ratio 1.75

# droid-configs-device's sparse/ ships /etc/ofono/binder.conf (+ binder.d), which Jolla's generic
# ofono-configs-binder also ships. Take over that package, per droid-configs.inc "Overwriting other configs".
Provides: ofono-configs
Obsoletes: ofono-configs-binder

%include droid-configs-device/droid-configs.inc
%include patterns/patterns-sailfish-device-adaptation-P26.inc
%include patterns/patterns-sailfish-device-configuration-P26.inc

# IMPORTANT if you want to comment out any macros in your .spec, delete the %
# sign, otherwise they will remain defined! E.g.:
#define some_macro "I'll not be defined because I don't have % in front"

