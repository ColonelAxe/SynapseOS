disableSerialization;
params [["_section","PROFILE"]];
private _d=findDisplay 87000;if (isNull _d) exitWith {};
if (_section=="MY LAYOUTS") then {_section="WORKSPACES"};
if (_section=="MY PROFILE") then {_section="PROFILE"};

{if (ctrlIDC _x>=2000 && {ctrlIDC _x<2200}) then {ctrlDelete _x}} forEach allControls _d;
{
    _x params ["_label","_value"];
    private _b=["SICS_Button",2090+_forEachIndex,[0.07+_forEachIndex*0.295,0.135,0.27,0.04],_label] call SICS_fnc_control;
    _b setVariable ["ATLAS_settingsSection",_value];_b ctrlSetBackgroundColor (if (_value==_section) then {[0.02,0.36,0.52,1]} else {[0.06,0.12,0.17,1]});
    _b ctrlAddEventHandler ["ButtonClick",{[(_this select 0) getVariable "ATLAS_settingsSection"] call SICS_fnc_settings}];
} forEach [["MY PROFILE","PROFILE"],["PREFERENCES","PREFERENCES"],["MY LAYOUTS","WORKSPACES"]];
if (_section=="WORKSPACES") exitWith {[] call SICS_fnc_settingsLayouts};
if (_section=="PREFERENCES") exitWith {
    ["SICS_Header",2100,[0.07,0.19,0.86,0.055],"FIELD USER / DISPLAY & NOTIFICATIONS"] call SICS_fnc_control;
    {
        _x params ["_key","_title","_enabled"];
        private _y=0.285+_forEachIndex*0.09;
        ["SICS_Text",2110+_forEachIndex,[0.07,_y,0.59,0.055],_title] call SICS_fnc_control;
        private _b=["SICS_Button",2120+_forEachIndex,[0.71,_y,0.22,0.055],["OFF","ON"] select _enabled] call SICS_fnc_control;
        _b setVariable ["ATLAS_pref",[_key,!_enabled]];
        _b ctrlAddEventHandler ["ButtonClick",{((_this select 0) getVariable "ATLAS_pref") call SICS_fnc_preferences;["PREFERENCES"] call SICS_fnc_settings}];
    } forEach [["voice","Spoken notification cues",ATLAS_voiceEnabled],["banners","Incoming notification banners",ATLAS_bannersEnabled],["trails","Vehicle movement trails",ATLAS_showTrails],["labels","Supplemental vehicle speed / altitude labels",ATLAS_showTrackLabels]];
    ["SICS_Text",2130,[0.07,0.625,0.32,0.025],"TEXT SIZE / LOCAL PREFERENCES"] call SICS_fnc_control;
    private _reset=["SICS_Button",2135,[0.07,0.66,0.30,0.055],"Restore defaults"] call SICS_fnc_control;
    _reset ctrlAddEventHandler ["ButtonClick",{profileNamespace setVariable ["ATLAS_preferences",[true,true,1,true,true]];saveProfileNamespace;[] call SICS_fnc_preferences;["PREFERENCES"] call SICS_fnc_settings}];
    {
        private _b=["SICS_Button",2131+_forEachIndex,[0.40+_forEachIndex*0.18,0.66,0.17,0.055],_x select 0] call SICS_fnc_control;
        _b setVariable ["ATLAS_scale",_x select 1];_b ctrlSetBackgroundColor (if (ATLAS_textScale==_x select 1) then {[0.02,0.36,0.52,1]} else {[0.06,0.12,0.17,1]});
        _b ctrlAddEventHandler ["ButtonClick",{["text",(_this select 0) getVariable "ATLAS_scale"] call SICS_fnc_preferences;["PREFERENCES"] call SICS_fnc_settings}];
    } forEach [["Compact",0.9],["Standard",1],["Large",1.15]];
    private _diag=["SICS_Button",2140,[0.07,0.765,0.41,0.065],"Write beta diagnostics to RPT"] call SICS_fnc_control;
    _diag ctrlAddEventHandler ["ButtonClick",{[] call SICS_fnc_diagnostics;hint "ATLAS build and runtime diagnostics written to your Arma RPT. No messages or player UID are included."}];
    private _notices=["SICS_Button",2141,[0.52,0.765,0.41,0.065],"Notification centre"] call SICS_fnc_control;
    _notices ctrlAddEventHandler ["ButtonClick",{["NOTIFICATIONS"] call SICS_fnc_launchApp}];
    ["SICS_Text",2142,[0.07,0.85,0.86,0.055],"Preferences are local. NATO markers and tracking eligibility remain controlled by the mission."] call SICS_fnc_control;
    [] call SICS_fnc_appHeader;[_d] call SICS_fnc_fitText;
};
(_d displayCtrl 2) ctrlSetText "SynapseOS / My Settings";
(_d displayCtrl 6) ctrlSetText "\x\sics\addons\core\ui\synapse_logo_ca.paa";
private _profile=player getVariable ["ATLAS_profile",profileNamespace getVariable ["ATLAS_profile_"+getPlayerUID player,[]]];
if (_profile isEqualTo []) then {_profile=[player] call SICS_fnc_profile};
["SICS_Header",2000,[0.07,0.19,0.86,0.055],"FIELD USER / MY PROFILE"] call SICS_fnc_control;
["SICS_Text",2001,[0.07,0.275,0.40,0.04],"PERSONAL CALLSIGN"] call SICS_fnc_control;
["SICS_Edit",2002,[0.07,0.32,0.40,0.065],_profile select 0] call SICS_fnc_control;
["SICS_Text",2003,[0.53,0.275,0.40,0.04],"ROLE"] call SICS_fnc_control;
["SICS_Edit",2004,[0.53,0.32,0.40,0.065],_profile select 1] call SICS_fnc_control;
["SICS_Text",2005,[0.07,0.425,0.40,0.04],"DISPLAY RANK"] call SICS_fnc_control;
private _rank=["SICS_Combo",2006,[0.07,0.47,0.40,0.065]] call SICS_fnc_control;
{private _i=_rank lbAdd _x;if (_x==_profile select 2) then {_rank lbSetCurSel _i}} forEach ["PRIVATE","CORPORAL","SERGEANT","LIEUTENANT","CAPTAIN","MAJOR","COLONEL"];
["SICS_Text",2007,[0.53,0.425,0.40,0.14],"Your role selects a suggested Operations view. It does not grant mission or commander permissions."] call SICS_fnc_control;
private _save=["SICS_Button",2008,[0.07,0.59,0.40,0.065],"Save profile"] call SICS_fnc_control;
_save ctrlAddEventHandler ["ButtonClick",{
    private _d=findDisplay 87000;
    private _profile=[[ctrlText (_d displayCtrl 2002),ctrlText (_d displayCtrl 2004),(_d displayCtrl 2006) lbText lbCurSel (_d displayCtrl 2006)]] call SICS_fnc_profileValidate;
    if (_profile isEqualTo []) exitWith {(_d displayCtrl 2012) ctrlSetText "Use 1–32 characters for callsign and role, and select a rank."};
    (_d displayCtrl 2012) ctrlSetText "Saving profile...";
    [player,"PROFILE",_profile,SICS_terminal] remoteExecCall ["SICS_fnc_server",2];
}];
["SICS_Text",2009,[0.07,0.705,0.40,0.04],"UNIT / GROUP CALLSIGN (LEADER ONLY)"] call SICS_fnc_control;
private _group=["SICS_Edit",2010,[0.07,0.75,0.40,0.065],groupId group player] call SICS_fnc_control;
private _apply=["SICS_Button",2011,[0.53,0.75,0.40,0.065],"Update unit callsign"] call SICS_fnc_control;
_group ctrlEnable (leader group player==player);_apply ctrlEnable (leader group player==player);
_apply ctrlAddEventHandler ["ButtonClick",{[player,"CALLSIGN",[ctrlText(findDisplay 87000 displayCtrl 2010)],SICS_terminal] remoteExecCall ["SICS_fnc_server",2]}];
["SICS_Text",2012,[0.07,0.85,0.86,0.065],"Profile changes are saved after server acceptance. Mission authority is configured separately by mission makers."] call SICS_fnc_control;
[] call SICS_fnc_appHeader;[_d] call SICS_fnc_fitText;
