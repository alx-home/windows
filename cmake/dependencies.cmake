include(FetchContent)

if(NOT COMMAND win32_library OR NOT win32_executable)
    FetchContent_Declare(
        build_tools
        GIT_REPOSITORY https://github.com/alx-home/build_tools
        GIT_TAG 8ea5a26601db8d93060ff7a5ecbd894c312db45e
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
        GIT_TAG 130119b2af6a1f20411b990e885541422863de2b
        GIT_PROGRESS TRUE
    )
    FetchContent_MakeAvailable(cpp_utils)
endif()
