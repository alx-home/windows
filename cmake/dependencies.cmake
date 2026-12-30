include(FetchContent)

if(NOT COMMAND win32_library OR NOT win32_executable)
    FetchContent_Declare(
        build_tools
        GIT_REPOSITORY https://github.com/alx-home/build_tools
        GIT_TAG 532417d71fdafad1c6194a320a68db284487278c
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
        GIT_TAG e58c80fb5c95cd800716497be61d48814cbed3d9
        GIT_PROGRESS TRUE
    )
    FetchContent_MakeAvailable(cpp_utils)
endif()
