#include "script_component.hpp"
/*
 * File: fnc_createDiaryInstructions.sqf
 * Author: Mildly_Interested
 * Date: 2023-09-22
 * Last Update: 2026-12-14
 * License: License: GNU General Public License v3.0 only - https://www.gnu.org/licenses/gpl-3.0-standalone.html
 *
 * Creates a diary record with instructions on how to use the save and restore radio settings feature.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Function reached the end [BOOL]
 *
 * Example:
 * call l6AA_acre_fnc_createDiaryInstructions;
 *
 * Public: No
 */

player createDiarySubject [QUOTE(ADDON), "ACRE Persistence"];
player createDiaryRecord [QUOTE(ADDON), ["Instructions", "<font size='15'>HOW TO USE</font><br/>
Setup your current radios with desired channel, volume, stereo, power and PTT key. Then ACE self interact and select <font color='#ffa4a4'>Save Radio Settings -> Confirm</font>.<br/><br/>
The next time you load into the server select <font color='#98d7ff'>Restore Radio Settings -> Confirm</font> to automatically load your previously saved channels, volumes, stereo, power (on/off) and PTTs.<br/><br/>
Select 'Show Radio Settings' to see what Radio Settings were saved previously.<br/><br/>
Settings are saved per server, so each server you play on has its own saved radio setup. By default a server is identified by its name. You can enter an IP or domain as 'Server profile name' in the CBA settings to file your settings under that instead. Settings saved before this feature are used on servers where you have not saved yet.<br/><br/>
In the CBA settings you can enable 'Automatically apply saved settings' to have your saved settings applied to new radios, for example after you pick up a loadout in the ACE Arsenal. Radios you already carry are left alone.<br/><br/>
Keep in mind you will need to carry the same types of radios in your inventory in order to restore all settings properly - only settings are restored, not the radios themselves. Saved settings will be restored per best effort even if some radios are missing from your inventory.<br/><br/>
<font size='15'>LIMITATIONS</font><br/>
Channels are saved as channel numbers, and a channel number belongs to the radio preset the mission uses. If the mission gives your radios a different preset than the one you saved with, the same channel numbers lead to different frequencies. You get a red hint when that happens: check your frequencies, and save again if the new preset is the right one.<br/><br/>
Settings saved with older versions of this mod do not include the power state or the preset. Save once again to add them."]];

true
