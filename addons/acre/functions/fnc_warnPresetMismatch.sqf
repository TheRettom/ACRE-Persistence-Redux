#include "script_component.hpp"
/*
 * File: fnc_warnPresetMismatch.sqf
 * Author: fork contributors
 * Date: 2026-12-14
 * License: GNU General Public License v3.0 only - https://www.gnu.org/licenses/gpl-3.0-standalone.html
 *
 * Saved channels are channel NUMBERS, and a channel number only means a frequency within a preset: channel 3 of
 * "default" is not channel 3 of "default3". If the mission (or a bug in it) gives the player a different preset than
 * the one the settings were saved under, a restore puts every radio on the wrong frequencies while looking successful.
 * This compares, for the radio types the player carries, the saved preset with the preset that type uses now,
 * and shows a hint if they differ.
 *
 * Arguments:
 * 0: Saved settings, as returned by l6AA_acre_fnc_getSavedSettings <ARRAY>
 * 1: Show the hint again if it is the same as the last one shown (default: true) <BOOL>
 *
 * Return Value:
 * A mismatch was found [BOOL]
 *
 * Example:
 * [_settings] call l6AA_acre_fnc_warnPresetMismatch;
 *
 * Public: No
 */

params [
    ["_settings", [], [[]]],
    ["_repeat", true, [true]]
];

_settings params [["_baseRadios", [], [[]]], "", "", "", "", "", ["_presets", [], [[]]]];

// Saves made before presets were recorded have nothing to compare
if (_presets isEqualTo []) exitWith {false};

// Only radio types the player carries matter: a mismatch on a type they do not have changes nothing
private _carriedTypes = ([] call acre_api_fnc_getCurrentRadioList) apply {[_x] call acre_api_fnc_getBaseRadio};

private _checked = [];
private _mismatches = [];
{
    private _savedPreset = _presets param [_forEachIndex, ""];
    if (_savedPreset isNotEqualTo "" && {_x in _carriedTypes} && {!(_x in _checked)}) then {
        _checked pushBack _x;
        private _currentPreset = [_x] call acre_api_fnc_getPreset;
        if (_currentPreset isNotEqualTo _savedPreset) then {
            private _name = (_x splitString "_" joinString " ") select [5];
            _mismatches pushBack format ["%1: saved %2, now %3", _name, _savedPreset, _currentPreset];
        };
    };
} forEach _baseRadios;

if (_mismatches isEqualTo []) exitWith {
    GVAR(lastPresetWarning) = "";
    false
};

private _text = _mismatches joinString ", ";
if (!_repeat && {_text isEqualTo GVAR(lastPresetWarning)}) exitWith {true};
GVAR(lastPresetWarning) = _text;

// Own hint ID, so it shows next to the restore result instead of replacing it
["acre_persistence_preset", "ACRE Persistence", "Radio preset differs from your save", _text, 8, [1, 0.29, 0.16, 1]] call acre_sys_list_fnc_displayHint;
diag_log text format ["[l6AA_acre] Preset mismatch with saved settings: %1", _text];

true
