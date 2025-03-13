# the minimum version of CMake.
cmake_minimum_required(VERSION 3.5.0)
project(cppjieba)

file(GLOB SELF_TEMP_SRC_FILES RELATIVE ${PROJECT_SOURCE_DIR} *.cc *.h *.hpp *.cpp)
list(APPEND SELF_SRC_FILES ${SELF_TEMP_SRC_FILES})

file(GLOB SELF_TEMP_SRC_FILES RELATIVE ${PROJECT_SOURCE_DIR} limonp/*.cc limonp/*.h limonp/*.hpp limonp/*.cpp)
list(APPEND SELF_SRC_FILES ${SELF_TEMP_SRC_FILES})