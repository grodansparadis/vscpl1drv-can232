# Linux-specific driver build

# Compiler flags
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fPIC -DCBC")
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -D__LINUX__ -fPIC -D_REENTRANT -fno-var-tracking-assignments")

# Warning flags
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -Wall")
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall")

# Optimization and debugging
if(CMAKE_BUILD_TYPE STREQUAL "Debug")
    set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -g")
    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -g")
endif()

# Define VSCP include paths
set(VSCP_INCLUDE_DIRS
    ${THIRD_PARTY_VSCP_DIR}/src/vscp/common
    ${THIRD_PARTY_VSCP_DIR}/src/common
)

# Create compatibility headers for naming differences (underscores vs hyphens)
# VSCP uses hyphens (canal-macro.h) but driver code expects underscores (canal_macro.h)
file(WRITE ${CMAKE_BINARY_DIR}/canal_macro.h "#include \"canal-macro.h\"\n")

# Add build directory to include paths for compatibility headers
set(VSCP_COMPAT_INCLUDE_DIR ${CMAKE_BINARY_DIR})

# Add both VSCP paths and compatibility path
include_directories(${VSCP_INCLUDE_DIRS} ${VSCP_COMPAT_INCLUDE_DIR} .)

# Find required packages
find_package(Threads REQUIRED)

# Check for required libraries
find_library(DL_LIBRARY dl)
find_library(M_LIBRARY m)

# Source files for the driver
set(CAN232DRV_SOURCES
    vscpl1drv-can232.cpp
    can232obj.cpp
    ${THIRD_PARTY_VSCP_DIR}/src/common/dllist.c
    ${THIRD_PARTY_VSCP_DIR}/src/common/com.cpp
)

set(CAN232DRV_HEADERS
    vscpl1drv-can232.h
    can232obj.h
)

# Create shared library
add_library(vscpl1drv-can232 SHARED ${CAN232DRV_SOURCES})

# Set include directories for the target
target_include_directories(vscpl1drv-can232 PRIVATE ${VSCP_INCLUDE_DIRS} ${VSCP_COMPAT_INCLUDE_DIR} .)

# Set version properties
set_target_properties(vscpl1drv-can232 PROPERTIES
    VERSION ${PROJECT_VERSION}
    SOVERSION ${MAJOR_VERSION})

# Link libraries
target_link_libraries(vscpl1drv-can232 PRIVATE
    ${CMAKE_DL_LIBS}
    Threads::Threads
    ${M_LIBRARY})

# Compiler definitions
target_compile_definitions(vscpl1drv-can232 PRIVATE
    MAJOR_VERSION=${MAJOR_VERSION}
    MINOR_VERSION=${MINOR_VERSION}
    RELEASE_VERSION=${RELEASE_VERSION}
    BUILD_VERSION=${BUILD_VERSION})

# Create static library
add_library(vscpl1drv-can232-static STATIC ${CAN232DRV_SOURCES})
set_target_properties(vscpl1drv-can232-static PROPERTIES
    OUTPUT_NAME vscpl1drv-can232
    VERSION ${PROJECT_VERSION})

# Set include directories for static target
target_include_directories(vscpl1drv-can232-static PRIVATE ${VSCP_INCLUDE_DIRS} ${VSCP_COMPAT_INCLUDE_DIR} .)

target_link_libraries(vscpl1drv-can232-static PRIVATE
    ${CMAKE_DL_LIBS}
    Threads::Threads
    ${M_LIBRARY})

target_compile_definitions(vscpl1drv-can232-static PRIVATE
    MAJOR_VERSION=${MAJOR_VERSION}
    MINOR_VERSION=${MINOR_VERSION}
    RELEASE_VERSION=${RELEASE_VERSION}
    BUILD_VERSION=${BUILD_VERSION})

# Optional: Build test executable
if(BUILD_TESTS)
    add_executable(test test.cpp ${CAN232DRV_SOURCES})
    target_include_directories(test PRIVATE ${VSCP_INCLUDE_DIRS} ${VSCP_COMPAT_INCLUDE_DIR} .)
    target_compile_definitions(test PRIVATE
        MAJOR_VERSION=${MAJOR_VERSION}
        MINOR_VERSION=${MINOR_VERSION}
        RELEASE_VERSION=${RELEASE_VERSION}
        BUILD_VERSION=${BUILD_VERSION})
    target_link_libraries(test PRIVATE
        ${CMAKE_DL_LIBS}
        Threads::Threads
        ${M_LIBRARY})
endif()

# Installation
#
# The driver goes to /var/lib/vscp/drivers/level1, where the VSCP daemon
# looks for Level I drivers, as vscpl1drv-can232.so (no "lib" prefix) with
# its versioned names. The static library and the headers are build
# products only and are not installed.
include(GNUInstallDirs)
set(DRIVER_INSTALL_DIR "/var/lib/vscp/drivers/level1" CACHE PATH "Where the driver is installed")
set_target_properties(vscpl1drv-can232 PROPERTIES PREFIX "")
install(TARGETS vscpl1drv-can232
    LIBRARY DESTINATION ${DRIVER_INSTALL_DIR})

install(FILES ${CMAKE_SOURCE_DIR}/README.md ${CMAKE_SOURCE_DIR}/LICENSE
    DESTINATION ${CMAKE_INSTALL_DOCDIR})

# Install man page if pandoc is available
find_program(PANDOC pandoc)
if(PANDOC)
    file(MAKE_DIRECTORY ${CMAKE_BINARY_DIR}/man)
    add_custom_command(OUTPUT vscpl1drv-can232.1
        COMMAND ${PANDOC} -s -t man ${CMAKE_SOURCE_DIR}/man/vscpl1drv-can232.1.md -o ${CMAKE_BINARY_DIR}/man/vscpl1drv-can232.1
        DEPENDS ${CMAKE_SOURCE_DIR}/man/vscpl1drv-can232.1.md
        COMMENT "Generating man page")
    add_custom_target(man ALL DEPENDS vscpl1drv-can232.1)
    install(FILES ${CMAKE_BINARY_DIR}/man/vscpl1drv-can232.1
            DESTINATION share/man/man1)
endif()
