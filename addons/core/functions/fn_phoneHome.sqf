// Tactical application drawer for the landscape phone. No third-party artwork.
disableSerialization;
private _d=findDisplay 87000;if (isNull _d) exitWith {};
[_d] call SICS_fnc_saveSession;
SICS_osApp="HOME";SICS_osLastApp="HOME";
[] call SICS_fnc_stopCamera;[] call SICS_fnc_cameraClose;
{if (ctrlIDC _x>=100) then {ctrlDelete _x}} forEach allControls _d;
{_x ctrlShow (ctrlIDC _x in [4,90,92])} forEach allControls _d;
(_d displayCtrl 92) ctrlSetPosition ([0.045,0.077,0.91,0.85] call SICS_fnc_rect);(_d displayCtrl 92) ctrlCommit 0;
(_d displayCtrl 92) ctrlSetText "\x\sics\addons\core\ui\wallpaper_phone_ca.paa";
private _shade=["SICS_Text",1790,[0.105,0.177,0.85,0.75],""] call SICS_fnc_control;_shade setVariable ["ATLAS_uiDecoration",true];_shade ctrlSetBackgroundColor [0.005,0.012,0.018,0.46];
SICS_osAppWidgets=[];ATLAS_phoneBadges=[];
private _tiles=[
    ["Map","OVERVIEW","MAP","atlas_glyph"],
    ["Messages","MESSAGES","APP","notifications_glyph"],
    ["Units","OVERVIEW","UNITS","atlas_glyph"],
    ["Orders","C2","APP","operations_glyph"],
    ["Reports","REPORTS","APP","operations_glyph"],
    ["TOC Manager","TOC_MANAGER","","operations_glyph"],
    ["ISR / live feeds","ISR","APP","camera_glyph"],
    ["Camera","CAMERA","","camera_glyph"],
    ["Alerts","NOTIFICATIONS","","notifications_glyph"],
    ["My profile","PROFILE","","settings_glyph"],
    ["Settings","SETTINGS","","settings_glyph"],
    ["Map tools","OVERVIEW","MAP","atlas_glyph"]
];
{if (!((_x select 0) in ["ATLAS","CAMERA","SETTINGS","NOTIFICATIONS","TOC_MANAGER"]) && {[] call (_x select 4)}) then {_tiles pushBack [_x select 1,_x select 0,"",_x select 2]}} forEach values SYNAPSE_apps;
private _pages=(ceil (count _tiles/12)) max 1;
private _page=(missionNamespace getVariable ["ATLAS_phonePage",0]) max 0 min (_pages-1);ATLAS_phonePage=_page;
["SICS_Text",1700,[0.125,0.195,0.79,0.04],["OPERATIONS","ADDITIONAL APPLICATIONS"] select (_page>0)] call SICS_fnc_control;
["SICS_Text",1701,[0.125,0.535,0.79,0.04],["SENSORS & SYSTEM","MORE TOOLS"] select (_page>0)] call SICS_fnc_control;
{
    _x params ["_title","_target","_pane","_glyph"];
    private _index=_forEachIndex;private _col=_index mod 6;private _row=floor (_index/6);
    private _xpos=0.125+_col*0.136;private _y=0.25+_row*0.34;
    private _button=["SICS_Button",1100+_index,[_xpos,_y,0.121,0.235],""] call SICS_fnc_control;
    _button ctrlSetBackgroundColor [0.012,0.019,0.023,0.96];_button ctrlSetTooltip _title; if (_target=="CAMERA" && {!(["camera",true] call SICS_fnc_policy)}) then {_button ctrlEnable false;_button ctrlSetTooltip "Camera disabled by mission policy"}; if (_target=="ISR" && {!(["drone",true] call SICS_fnc_policy)} && {!(["helmet",true] call SICS_fnc_policy)} && {!(["ipCamera",true] call SICS_fnc_policy)}) then {_button ctrlEnable false;_button ctrlSetTooltip "ISR sensors disabled by mission policy"};
    _button setVariable ["ATLAS_destination",[_target,_pane]];
    _button ctrlAddEventHandler ["ButtonClick",{((_this select 0) getVariable "ATLAS_destination") call SICS_fnc_phoneLaunch}];
    _button ctrlAddEventHandler ["MouseEnter",{(_this select 0) ctrlSetBackgroundColor [0.035,0.18,0.20,1]}];
    _button ctrlAddEventHandler ["MouseExit",{(_this select 0) ctrlSetBackgroundColor [0.012,0.019,0.023,0.96]}];
    private _ih=0.095;private _iw=_ih*(SICS_viewport select 3)/pixelH*pixelW/(SICS_viewport select 2);
    private _picture=["RscPicture",1200+_index,[_xpos+(0.121-_iw)/2,_y+0.035,_iw,_ih],(if (_glyph find ".paa">=0) then {_glyph} else {"\x\sics\addons\core\ui\"+_glyph+"_ca.paa"})] call SICS_fnc_control;
    _picture ctrlSetTextColor [0.72,0.81,0.83,1];
    private _label=["SICS_AppLabel",1300+_index,[_xpos+0.004,_y+0.165,0.113,0.05],_title] call SICS_fnc_control;_label setVariable ["ATLAS_visualParent",1100+_index];
    private _badge=0;
    if (_target in ["MESSAGES","C2","REPORTS"]) then {_badge=(missionNamespace getVariable ["SICS_unread",createHashMap]) getOrDefault [_target,0]};
    if (_target=="NOTIFICATIONS") then {_badge=count ((missionNamespace getVariable ["SICS_notificationHistory",[]]) select {!(_x param [5,false])})};
    ["SICS_Text",1400+_index,[_xpos+0.085,_y+0.005,0.035,0.035],["",str _badge] select (_badge>0)] call SICS_fnc_control;
ATLAS_phoneBadges pushBack [_target,1400+_index];
} forEach (_tiles select [_page*12,12]);
["SICS_AppLabel",1004,[0.78,0.885,0.16,0.026],format ["%1/%2/%3",date select 2,date select 1,date select 0]] call SICS_fnc_control;
if (_pages>1) then {
    private _prev=["SICS_Button",1702,[0.39,0.86,0.11,0.045],"Previous"] call SICS_fnc_control;_prev ctrlEnable (_page>0);_prev ctrlAddEventHandler ["ButtonClick",{ATLAS_phonePage=ATLAS_phonePage-1;[] call SICS_fnc_phoneHome}];
    ["SICS_AppLabel",1703,[0.51,0.86,0.12,0.045],format ["%1 / %2",_page+1,_pages]] call SICS_fnc_control;
    private _next=["SICS_Button",1704,[0.64,0.86,0.11,0.045],"Next"] call SICS_fnc_control;_next ctrlEnable (_page+1<_pages);_next ctrlAddEventHandler ["ButtonClick",{ATLAS_phonePage=ATLAS_phonePage+1;[] call SICS_fnc_phoneHome}];
};
[] call SICS_fnc_phoneShell;
