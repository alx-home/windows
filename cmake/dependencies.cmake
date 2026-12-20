include(FetchContent)

if(NOT COMMAND win32_library OR NOT win32_executable)
    FetchContent_Declare(
        build_tools
        GIT_REPOSITORY https://github.com/alx-home/build_tools
        GIT_TAG 0446199aa96f0b299eb79a92aaeb27c98eb41143
        GIT_PROGRESS TRUE
    )
    FetchContent_MakeAvailable(build_tools)
    include(${build_tools_SOURCE_DIR}/cmake/win32_library.cmake)
    include(${build_tools_SOURCE_DIR}/cmake/win32_executable.cmake)
endif()

if(NOT TARGET alx-home::cpp_utils)
    FetchContent_Declare(
        cpp_utils
        GIT_REPOSITORY https://github.com/alx-home/cpp_utils
        GIT_TAG 4b3b0f403e85121ccc10b05e6cbc05d49dd48e68
        GIT_PROGRESS TRUE
    )
    FetchContent_MakeAvailable(cpp_utils)
endif()
