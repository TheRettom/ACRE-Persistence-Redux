#include "script_component.hpp"
/*
 * File: fnc_getSavedSettings.sqf
 * Author: Mildly_Interested, fork contributors
 * Date: 2026-11-04
 * Last Update: 2026-12-14
 * License: GNU General Public License v3.0 only - https://www.gnu.org/licenses/gpl-3.0-standalone.html
 *
 * Gets the radio settings saved for a server from the profileNamespace.
 * If nothing was saved for that server yet, falls back to the single shared set of settings that
 * versions before per-server profiles wrote (so existing saves keep working until the player saves on that server).
 *
 * Arguments:
 * 0: Server key (default: key of the current server) <STRING>
 *
 * Return Value:
 * [baseRadios, channels, volumes, spatials, serverKey, isLegacy, presets, powerStates], or [] if nothing is saved [ARRAY]
 * presets and powerStates are empty for saves made before they were recorded.
 *
 * Example:
 * private _settings = [] call l6AA_acre_fnc_getSavedSettings;
 *
 * Public: No
 */

params [["_key", call FUNC(getServerKey), [""]]];

private _profiles = profileNamespace getVariable [QGVAR(serverProfiles), []];
private _index = _profiles findIf {(_x select 0) isEqualTo _key};

if (_index != -1) exitWith {
    (_profiles select _index) params ["", ["_radioSettings", [], [[]]], ["_extra", [], [[]]]];
    _radioSettings params [["_baseRadios", [], [[]]], ["_channels", [], [[]]], ["_volumes", [], [[]]], ["_spatials", [], [[]]]];
    _extra params [["_presets", [], [[]]], ["_powerStates", [], [[]]]];
    +[_baseRadios, _channels, _volumes, _spatials, _key, false, _presets, _powerStates]
};

// Fallback: settings saved by versions without server profiles
private _baseRadios = profileNamespace getVariable [QGVAR(baseRadios), []];

if (_baseRadios isEqualTo []) exitWith {[]};

// Copied, like the per-server branch, so callers can never modify the stored save by accident
+[
    _baseRadios,
    profileNamespace getVariable [QGVAR(channels), []],
    profileNamespace getVariable [QGVAR(volumes), []],
    profileNamespace getVariable [QGVAR(spatials), []],
    _key,
    true,
    [],
    []
]
