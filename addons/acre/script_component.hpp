#define COMPONENT acre
#define COMPONENT_BEAUTIFIED ACRE
#include "\z\l6AA\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// Development only: recompiles every function on each mission start instead of using CBA's compile cache
// (which also makes the functions read-only). Uncomment while editing scripts with file patching.
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_ADDON_TEMPLATE
    #define DEBUG_MODE_FULL
#endif
    #ifdef DEBUG_SETTINGS_ADDON_TEMPLATE
    #define DEBUG_SETTINGS DEBUG_SETTINGS_ADDON_TEMPLATE
#endif

#include "\z\l6AA\addons\main\script_macros.hpp"
