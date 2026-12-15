#include "script_component.hpp"
/*
 * File: fnc_markHandled.sqf
 * Author: fork contributors
 * Date: 2026-12-14
 * License: GNU General Public License v3.0 only - https://www.gnu.org/licenses/gpl-3.0-standalone.html
 *
 * Remembers radios whose settings were applied or deliberately left alone, so automatic apply never overwrites them.
 * The list is capped, but radios the player still carries are never dropped from it: dropping one would let
 * automatic apply overwrite settings the player changed by hand.
 *
 * Arguments:
 * 0: Radio IDs <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [[] call acre_api_fnc_getCurrentRadioList] call l6AA_acre_fnc_markHandled;
 *
 * Public: No
 */

#define MAX_HANDLED 100

params [["_radios", [], [[]]]];

{
    GVAR(handledRadios) pushBackUnique _x;
} forEach _radios;

if (count GVAR(handledRadios) > MAX_HANDLED) then {
    private _carried = GVAR(handledRadios) arrayIntersect ([] call acre_api_fnc_getCurrentRadioList);
    private _others = GVAR(handledRadios) - _carried;
    private _keep = (MAX_HANDLED - count _carried) max 0;
    // Keep the most recently handled of the radios no longer carried
    GVAR(handledRadios) = (_others select [((count _others) - _keep) max 0, _keep]) + _carried;
};
