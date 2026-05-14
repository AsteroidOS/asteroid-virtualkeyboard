cmake_minimum_required(VERSION 3.20)

project(
	asteroid-virtualkeyboard
	VERSION 2.1.0
	DESCRIPTION "Virtual keyboard for AsteroidOS"
)

include(FeatureSummary)
include(GNUInstallDirs)

add_subdirectory(styles)

feature_summary(WHAT ALL FATAL_ON_MISSING_REQUIRED_PACKAGES)
