#include "script_component.hpp"
/*
 * File: fnc_restoreRadiosOnRespawn.sqf
 * Author: Darojax, KrippeJaevel, Mildly_Interested, fork contributors
 * Date: 2023-08-24
 * Last Update: 2026-12-14
 * License: GNU General Public License v3.0 only - https://www.gnu.org/licenses/gpl-3.0-standalone.html
 *
 * Adds respawn event handler to restore radios on respawn: the settings of the radios on the corpse
 * (channel, volume, ear, power state and PTT order) are put on the radios the new unit carries.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Function reached the end [BOOL]
 *
 * Example:
 * call l6AA_acre_fnc_restoreRadiosOnRespawn;
 *
 * Public: No
 */

player addEventHandler ["Respawn", {
    params ["_unit", "_corpse"];
    if !GVAR(restoreRadiosOnRespawn) exitWith {};

    private _radios = [];
    {
        _radios append ([_x, _corpse] call acre_api_fnc_getAllRadiosByType);
    } forEach (GVAR(radioTypesToRestore) splitString "', ");

    // Nothing to restore if the corpse carried no radios
    if (_radios isEqualTo []) exitWith {};

    ([_radios, GVAR(amountOfRadiosToRestore)] call FUNC(readRadioSettings)) params ["_baseRadios", "_channels", "_volumes", "_spatials", "", "_powerStates"];
    private _settings = [_baseRadios, _channels, _volumes, _spatials, "", false, [], _powerStates];

    // Puts the corpse's settings on the radios that already have their ACRE ID. Also run when the wait below
    // times out, so a slow ID assignment restores what is there instead of nothing.
    private _restore = {
        params ["_settings"];
        if ([_settings] call FUNC(applySettings) < 0) exitWith {};
        // These radios now carry the settings from the corpse, automatic apply must not overwrite them
        [[] call acre_api_fnc_getCurrentRadioList] call FUNC(markHandled);
    };

    // ACRE gives each respawned radio its ID one at a time (a server round trip each). hasRadio turns true with
    // the FIRST one, so waiting on it alone restored only the radios that happened to be ready (often one of two).
    // isInitialized is true once no radio on the unit is still waiting for its ID.
    [
        {
            params ["", "_unit"];
            [_unit] call acre_api_fnc_hasRadio && {[_unit] call acre_api_fnc_isInitialized}
        },
        _restore,
        [_settings, _unit],
        GVAR(restoreRadiosOnRespawnDelay),
        _restore
    ] call CBA_fnc_waitUntilAndExecute;
}];

true
