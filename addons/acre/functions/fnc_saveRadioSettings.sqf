#include "script_component.hpp"
/*
 * File: fnc_saveRadioSettings.sqf
 * Author: Darojax, KrippeJaevel, Mildly_Interested, fork contributors
 * Date: 2023-08-24
 * Last Update: 2026-12-14
 * License: GNU General Public License v3.0 only - https://www.gnu.org/licenses/gpl-3.0-standalone.html
 *
 * Gets the current radio settings and saves them to the profileNamespace, under the current server.
 *
 * Saved entry: [serverKey, [baseRadios, channels, volumes, spatials], [presets, powerStates]]
 * The third element was added later. It is kept apart from the second so builds that do not know it still read
 * the save correctly.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Function reached the end [BOOL]
 *
 * Example:
 * call l6AA_acre_fnc_saveRadioSettings;
 *
 * Public: No
 */

private _radios = [] call acre_api_fnc_getCurrentRadioList;

// Check if the player is carrying any radios, if not, show the hint and exit
if (_radios isEqualTo []) exitWith {
    ["acre_persistence", "ACRE Persistence", "You are not carrying any radios", "Nothing to save", 3, [1, 0.8, 0, 1]] call acre_sys_list_fnc_displayHint;
    false
};

// Same maximum as the "Number of radios to restore" setting
([_radios, 10] call FUNC(readRadioSettings)) params ["_baseRadios", "_channels", "_volumes", "_spatials", "_presets", "_powerStates"];

// Save under the current server, replacing any earlier save for that server
private _key = call FUNC(getServerKey);
private _profiles = profileNamespace getVariable [QGVAR(serverProfiles), []];
private _entry = [_key, [_baseRadios, _channels, _volumes, _spatials], [_presets, _powerStates]];
private _index = _profiles findIf {(_x select 0) isEqualTo _key};

if (_index == -1) then {
    _profiles pushBack _entry;
} else {
    _profiles set [_index, _entry];
};

profileNamespace setVariable [QGVAR(serverProfiles), _profiles];
// Write to disk now: the profile is otherwise only written when the game exits normally, so a crash lost the save
saveProfileNamespace;

["acre_persistence", "ACRE Persistence", "Radio Settings Saved", format ["Server: %1", _key], 3, [0.13, 0.61, 0.12, 1]] call acre_sys_list_fnc_displayHint;

true
