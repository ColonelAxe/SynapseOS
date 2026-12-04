// SynapseOS phone shortcuts. All destinations use the existing authorised workflows.
params ["_target",["_pane",""]];
if (_target=="HOME") exitWith {[] call SICS_fnc_osHome};
if (_target in (missionNamespace getVariable ["SYNAPSE_apps",createHashMap]) && {_target!="ATLAS"}) exitWith {[_target] call SICS_fnc_launchApp};
if (_target=="PROFILE") exitWith {["SETTINGS"] call SICS_fnc_launchApp;["PROFILE"] call SICS_fnc_settings};
["ATLAS"] call SICS_fnc_launchApp;
if (isNull findDisplay 87000) exitWith {};
SICS_tab=_target;[] call SICS_fnc_page;
if (_pane!="") then {SICS_mobilePane=_pane;[] call SICS_fnc_layout};
