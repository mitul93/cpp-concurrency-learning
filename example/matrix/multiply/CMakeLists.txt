file(GLOB_RECURSE EXAMPLE_SOURCES CONFIGURE_DEPENDS "*.cpp")

foreach(SRC ${EXAMPLE_SOURCES})
    # Get the filename without the extension.
    get_filename_component(EXE_NAME "${SRC}" NAME_WE)

    # Get the directory containing the source file.
    get_filename_component(DIR "${SRC}" DIRECTORY)

    # Get the name of that directory.
    get_filename_component(DIR_NAME "${DIR}" NAME)

    # Create three executable targets from the same source file.
    foreach(VARIANT O0 O1 O3)
        set(TARGET "${DIR_NAME}_${EXE_NAME}-${VARIANT}")

        message(STATUS "Adding example: ${TARGET}")

        add_executable(${TARGET} "${SRC}")

        # Each variant gets a different optimization level.
        if(VARIANT STREQUAL "O0")
            target_compile_options(${TARGET} PRIVATE -O0 -g)
        elseif(VARIANT STREQUAL "O1")
            target_compile_options(${TARGET} PRIVATE -O1 -g)
        elseif(VARIANT STREQUAL "O3")
            target_compile_options(${TARGET} PRIVATE -O3 -g)
        endif()

        # Add files in src/ directory
        target_include_directories(${TARGET}
            PRIVATE
            ${PROJECT_SOURCE_DIR}/src
        )

    endforeach()
endforeach()