include(FetchContent)

if(NOT COMMAND win32_library OR NOT win32_executable)
    FetchContent_Declare(
        build_tools
        GIT_REPOSITORY https://github.com/alx-home/build_tools
        GIT_TAG 8ba65cf9c9db442f6fa41e478acba3b14cc5b43f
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
        GIT_TAG dbb788762f3b5a9149bc3cb60d3e14259d16e951
        GIT_PROGRESS TRUE
    )
    FetchContent_MakeAvailable(cpp_utils)
endif()
