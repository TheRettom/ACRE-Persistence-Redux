#include "script_component.hpp"
ADDON = false;

#include "XEH_PREP.hpp"

// Unique radio IDs that already had their settings applied (or were deliberately left alone) this session
GVAR(handledRadios) = [];
// True while an auto-apply cycle is waiting for ACRE to finish converting radios
GVAR(autoApplyPending) = false;
// Last preset warning shown by an automatic apply, so the same warning does not repeat on every arsenal visit
GVAR(lastPresetWarning) = "";

#include "initSettings.inc.sqf"

ADDON = true;
