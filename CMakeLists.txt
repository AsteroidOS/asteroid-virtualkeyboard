cmake_minimum_required(VERSION 3.20)

project(
	asteroid-virtualkeyboard
	VERSION 2.1.0
	DESCRIPTION "Virtual keyboard for AsteroidOS"
)

find_package(ECM REQUIRED NO_MODULE)
find_package(AsteroidApp REQUIRED)

set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH} ${ASTEROID_MODULE_PATH})

include(FeatureSummary)
include(GNUInstallDirs)
include(ECMFindQmlModule)

add_subdirectory(styles)

feature_summary(WHAT ALL FATAL_ON_MISSING_REQUIRED_PACKAGES)
