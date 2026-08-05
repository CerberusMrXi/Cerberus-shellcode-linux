cmake_minimum_required(VERSION 3.10)
project(CerberusShell VERSION 1.0.0)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Options
option(BUILD_TESTS "Build tests" OFF)
option(ENABLE_DEBUG "Enable debug build" OFF)

# Set build type
if(ENABLE_DEBUG)
    set(CMAKE_BUILD_TYPE Debug)
else()
    set(CMAKE_BUILD_TYPE Release)
endif()

# Compiler flags
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -pthread -fno-stack-protector -z execstack")

# Main executable
add_executable(cerberus cerberus.cpp)

# Target properties
target_compile_features(cerberus PRIVATE cxx_std_17)

# Install
install(TARGETS cerberus RUNTIME DESTINATION bin)

# Configuration file
install(FILES config.yaml DESTINATION /etc/cerberus/)

# Documentation
install(FILES README.md LICENSE DESTINATION share/doc/cerberus/)
