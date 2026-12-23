cmake_minimum_required(VERSION 3.20)

project(
	asteroid-virtualkeyboard
	VERSION 3.0.0
	DESCRIPTION "Virtual keyboard for AsteroidOS"
)

include(FeatureSummary)
include(GNUInstallDirs)

add_subdirectory(styles)

# QT_VIRTUALKEYBOARD_LAYOUT_PATH has to point to the installed layouts
install(DIRECTORY layouts components
	DESTINATION "${CMAKE_INSTALL_DATADIR}/asteroid-virtualkeyboard")

feature_summary(WHAT ALL FATAL_ON_MISSING_REQUIRED_PACKAGES)
