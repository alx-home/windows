include(FetchContent)

if(NOT COMMAND win32_library OR NOT win32_executable)
    FetchContent_Declare(
        build_tools
        GIT_REPOSITORY https://github.com/alx-home/build_tools
        GIT_TAG 41a7abbb4869a84b1bb51262b8715a2a2506f0e8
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
        GIT_TAG 0de0a0f87cd1bba0061093de4dd8ca87433dece9
        GIT_PROGRESS TRUE
    )
    FetchContent_MakeAvailable(cpp_utils)
endif()
