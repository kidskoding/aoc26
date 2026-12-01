add_rules("plugin.compile_commands.autoupdate", {outputdir = "."})
add_rules("mode.debug", "mode.release")
set_languages("c++23")

target("aoc26")
    set_kind("binary")
    add_files("src/*.cpp")
    add_includedirs("include")
    -- inputs are read relative to the project root
    set_rundir("$(projectdir)")
