get_filename_component(TARGET ${CMAKE_CURRENT_SOURCE_DIR} NAME)

message(STATUS "Adding example: ${TARGET}")

add_executable(${TARGET}
    main.cpp
)

target_include_directories(${TARGET}
    PRIVATE
        ${PROJECT_SOURCE_DIR}/src
    )