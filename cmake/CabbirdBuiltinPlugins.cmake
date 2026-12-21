# Built-in package declarations. cabbird_add_plugin owns staging and installation.

set(CABBIRD_PLUGIN_ROOT "${CMAKE_CURRENT_BINARY_DIR}/package")
include("${CMAKE_CURRENT_LIST_DIR}/RemoveRetiredPluginPackages.cmake")
unset(CABBIRD_PLUGIN_ROOT)

if(CABBIRD_BUILD_BUILTIN_PLUGINS)
    cabbird_add_plugin(RarityScan
        SOURCES plugins/RarityScan/plugin.cpp plugins/RarityScan/pet_catch.cpp
        MANIFEST plugins/RarityScan/manifest.json
        PACKAGE_NAME RarityScan)
    target_link_libraries(RarityScan PRIVATE nlohmann_json::nlohmann_json)
    # The restored scan owns managed roots that must unwind after an SEH fault.
    get_target_property(rarity_scan_compile_options RarityScan COMPILE_OPTIONS)
    list(REMOVE_ITEM rarity_scan_compile_options /EHsc)
    set_property(TARGET RarityScan PROPERTY COMPILE_OPTIONS "${rarity_scan_compile_options}")
    target_compile_options(RarityScan PRIVATE /utf-8 /EHa)
    # The shared plugin PCH uses /EHsc and cannot share this exception model.
    set_property(TARGET RarityScan PROPERTY DISABLE_PRECOMPILE_HEADERS ON)
endif()

# Each preview build refreshes the same package inventory as the release.
get_property(CABBIRD_BUILTIN_PLUGIN_TARGETS GLOBAL PROPERTY CABBIRD_RELEASE_PLUGIN_TARGETS)
if(TARGET cabbird_platform_preview)
    add_custom_target(cabbird_preview_retired_packages
        COMMAND "${CMAKE_COMMAND}"
            "-DCABBIRD_PLUGIN_ROOT=$<TARGET_FILE_DIR:cabbird_platform_preview>/Cabbird/plugins"
            -P "${CMAKE_CURRENT_SOURCE_DIR}/cmake/RemoveRetiredPluginPackages.cmake"
        VERBATIM)
    add_dependencies(cabbird_platform_preview cabbird_preview_retired_packages)
    foreach(cabbird_plugin_target IN LISTS CABBIRD_BUILTIN_PLUGIN_TARGETS)
        get_target_property(cabbird_package_name ${cabbird_plugin_target} CABBIRD_PACKAGE_NAME)
        get_target_property(cabbird_manifest ${cabbird_plugin_target} CABBIRD_PACKAGE_MANIFEST)
        get_filename_component(cabbird_package_source "${cabbird_manifest}" DIRECTORY)
        set(cabbird_preview_package "$<TARGET_FILE_DIR:cabbird_platform_preview>/Cabbird/plugins/${cabbird_package_name}")
        add_custom_target(${cabbird_plugin_target}_preview_package
            COMMAND "${CMAKE_COMMAND}"
                "-DCABBIRD_PACKAGE_SOURCE=${cabbird_package_source}"
                "-DCABBIRD_PACKAGE_MANIFEST=${cabbird_manifest}"
                "-DCABBIRD_PACKAGE_DIRECTORY=${cabbird_preview_package}"
                -P "${CMAKE_CURRENT_SOURCE_DIR}/cmake/sdk/SyncPluginPackage.cmake"
            COMMAND "${CMAKE_COMMAND}" -E copy_if_different
                "$<TARGET_FILE:${cabbird_plugin_target}>" "${cabbird_preview_package}/plugin.dll"
            DEPENDS ${cabbird_plugin_target}
            VERBATIM)
        add_dependencies(cabbird_platform_preview ${cabbird_plugin_target}_preview_package)
    endforeach()
endif()
