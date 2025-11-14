cmake_minimum_required(VERSION 3.14)

add_subdirectory(../bsp bsp)

include(../bsp/toolchain.cmake)

project(hello)

add_executable(hello.elf)

target_sources(hello.elf
    PRIVATE
        hello.c
)

target_include_directories(hello.elf
    PRIVATE
    PUBLIC
)

target_link_libraries(hello.elf
    PRIVATE
        -T "${BspLinkerScript}" -nostdlib
        "${ExtraArchiveLibraries}"
        -Wl,--start-group "${BspLibraryName}" -lc -lstdc++ -lgcc -lm -Wl,--end-group
)

# Create objdump from ELF.
set(objdump hello.elf.objdump)
add_custom_command(
    OUTPUT "${objdump}"
    DEPENDS hello.elf
    COMMAND "${ToolchainObjdump}" "${ToolchainObjdumpFlags}" hello.elf >
            "${objdump}"
    COMMENT "Creating ${objdump}."
    VERBATIM
)
add_custom_target(create-objdump ALL DEPENDS "${objdump}")

# Report space free for stack + heap. Note that the file below is never created
# so the report is always output on build.
set(stack_report_file hello.elf.stack_report)
add_custom_command(
    OUTPUT "${stack_report_file}"
    DEPENDS hello.elf
    COMMAND niosv-stack-report -p "${ToolchainPrefix}" hello.elf
    COMMENT "Reporting memory available for stack + heap in hello.elf."
    VERBATIM
)
add_custom_target(niosv-stack-report ALL DEPENDS "${stack_report_file}")
