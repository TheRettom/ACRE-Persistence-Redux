#include "script_component.hpp"
/*
 * File: fnc_readRadioSettings.sqf
 * Author: Darojax, KrippeJaevel, Mildly_Interested, fork contributors
 * Date: 2026-12-14
 * License: GNU General Public License v3.0 only - https://www.gnu.org/licenses/gpl-3.0-standalone.html
 *
 * Reads the settings of a list of radios, PTT radios first (in PTT order), then the rest.
 * Shared by the manual save and the respawn restore.
 *
 * Arguments:
 * 0: Radio IDs <ARRAY>
 * 1: Maximum number of radios to read (default: 10) <NUMBER>
 *
 * Return Value:
 * [baseRadios, channels, volumes, spatials, presets, powerStates] [ARRAY]
 * presets: the preset the radio's class uses on this client (what its channel numbers mean)
 * powerStates: 1 = on, 0 = off
 *
 * Example:
 * [[] call acre_api_fnc_getCurrentRadioList] call l6AA_acre_fnc_readRadioSettings;
 *
 * Public: No
 */

params [
    ["_radios", [], [[]]],
    ["_max", 10, [0]]
];

// PTT radios first, in PTT order, so the saved PTT1, PTT2 and PTT3 radios can be assigned again
private _pttAssignment = [] call acre_api_fnc_getMultiPushToTalkAssignment;
private _sorted = _pttAssignment select {_x in _radios};
_sorted append (_radios - _sorted);

private _baseRadios = [];
private _channels = [];
private _volumes = [];
private _spatials = [];
private _presets = [];
private _powerStates = [];

{
    if (_forEachIndex >= _max) exitWith {};
    private _baseRadio = [_x] call acre_api_fnc_getBaseRadio;
    _baseRadios pushBack _baseRadio;
    _channels pushBack ([_x] call acre_api_fnc_getRadioChannel);
    _volumes pushBack ([_x] call acre_api_fnc_getRadioVolume);
    _spatials pushBack ([_x] call acre_api_fnc_getRadioSpatial);
    _presets pushBack ([_baseRadio] call acre_api_fnc_getPreset);
    // Some radios report a fraction while booting or shutting down (PRC-152), anything above 0 counts as on
    _powerStates pushBack parseNumber (([_x] call acre_api_fnc_getRadioOnOffState) > 0);
} forEach _sorted;

[_baseRadios, _channels, _volumes, _spatials, _presets, _powerStates]
