cmake_minimum_required(VERSION 3.22)

if(NOT CABBIRD_PLUGIN_ROOT)
    message(FATAL_ERROR "Retired package cleanup requires a plugin root")
endif()
file(REAL_PATH "${CABBIRD_PLUGIN_ROOT}" cabbird_plugin_root)
foreach(cabbird_retired_package IN ITEMS
    AlwaysCrit
    AppearanceTools
    AutoLoot
    AutoPuzzle
    AutoShop
    BackgroundMute
    BetterPose
    BossKibo
    BuffTools
    CameraTools
    CaptureBook
    CharacterScale
    Collectibles
    CombatTools
    DamageReplay
    DamageStats
    DormOutfit
    EasyRotation
    EggHud
    EntityOverlay
    EntityTeleport
    EquipHelper
    ExplorationTools
    FakeUID
    FirstPerson
    FpsUnlock
    FreeFlight
    GachaTracker
    GlobalSpeed
    GodMode
    HomeAutomation
    HomeInventory
    HomeKiboPlanner
    KeepOneHp
    KiboEggScanner
    KiboOrganize
    KiboRelease
    KiboSkillAuto
    LuaConsole
    MapMarkers
    ModelSwap
    MoveSpeed
    NoCameraFade
    NoSkillCD
    ObjectInspector
    PartsHide
    PlayerCoords
    PlayerTeleport
    Radar
    RouteCapture
    SpecialAppearanceandOpacity
    SpecialDormOutfit
    SpecialKiboMarkers
    SpecialOutfit
    StatusBar
    StoryTools
    TrialKibo
    UnityDump
    WorkKibo
    WorldTools)
    set(cabbird_package "${cabbird_plugin_root}/${cabbird_retired_package}")
    if(NOT EXISTS "${cabbird_package}" AND NOT IS_SYMLINK "${cabbird_package}")
        continue()
    endif()
    file(REAL_PATH "${cabbird_package}" cabbird_resolved_package)
    cmake_path(IS_PREFIX cabbird_plugin_root "${cabbird_resolved_package}" NORMALIZE cabbird_inside_root)
    if(IS_SYMLINK "${cabbird_package}" OR NOT cabbird_inside_root OR
       NOT cabbird_resolved_package STREQUAL cabbird_package OR
       cabbird_resolved_package STREQUAL cabbird_plugin_root)
        message(FATAL_ERROR "Retired plugin package escapes its destination: ${cabbird_package}")
    endif()
    file(REMOVE_RECURSE "${cabbird_resolved_package}")
endforeach()
