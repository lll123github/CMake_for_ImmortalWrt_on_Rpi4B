cmake_minimum_required(VERSION 3.10)

# Settings:
set(CTEST_DASHBOARD_ROOT                "/home/linucong/immortal_build/immortalwrt-toolchain-24.10.3-bcm27xx-bcm2711_gcc-13.3.0_musl.Linux-x86_64/toolchain-aarch64_cortex-a72_gcc-13.3.0_musl/projects/CMake/build/Tests/CTestTest")
set(CTEST_SITE                          "linucong-Precision-3460")
set(CTEST_BUILD_NAME                    "CTestTest-Linux-aarch64-openwrt-linux-musl-g++-Scheduler")

set(CTEST_SOURCE_DIRECTORY              "/home/linucong/immortal_build/immortalwrt-toolchain-24.10.3-bcm27xx-bcm2711_gcc-13.3.0_musl.Linux-x86_64/toolchain-aarch64_cortex-a72_gcc-13.3.0_musl/projects/CMake/Tests/CTestTestScheduler")
set(CTEST_BINARY_DIRECTORY              "/home/linucong/immortal_build/immortalwrt-toolchain-24.10.3-bcm27xx-bcm2711_gcc-13.3.0_musl.Linux-x86_64/toolchain-aarch64_cortex-a72_gcc-13.3.0_musl/projects/CMake/build/Tests/CTestTestScheduler")
set(CTEST_CVS_COMMAND                   "")
set(CTEST_CMAKE_GENERATOR               "Unix Makefiles")
set(CTEST_CMAKE_GENERATOR_PLATFORM      "")
set(CTEST_CMAKE_GENERATOR_TOOLSET       "")
set(CTEST_BUILD_CONFIGURATION           "$ENV{CMAKE_CONFIG_TYPE}")
set(CTEST_COVERAGE_COMMAND              "/usr/bin/gcov")
set(CTEST_NOTES_FILES                   "${CTEST_SCRIPT_DIRECTORY}/${CTEST_SCRIPT_NAME}")

#CTEST_EMPTY_BINARY_DIRECTORY(${CTEST_BINARY_DIRECTORY})

# Remove old cost data file if it exists
if(EXISTS "${CTEST_BINARY_DIRECTORY}/Testing/Temporary/CTestCostData.txt")
  file(REMOVE "${CTEST_BINARY_DIRECTORY}/Testing/Temporary/CTestCostData.txt")
endif()

CTEST_START(Experimental)
CTEST_CONFIGURE(BUILD "${CTEST_BINARY_DIRECTORY}" RETURN_VALUE res)
CTEST_BUILD(BUILD "${CTEST_BINARY_DIRECTORY}" RETURN_VALUE res)
CTEST_TEST(BUILD "${CTEST_BINARY_DIRECTORY}" RETURN_VALUE res PARALLEL_LEVEL 5)
# Run test set a second time to make sure they run in reverse order
CTEST_TEST(BUILD "${CTEST_BINARY_DIRECTORY}" RETURN_VALUE res PARALLEL_LEVEL 5)
