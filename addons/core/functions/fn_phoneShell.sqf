// Shared phone chrome; idempotent reflow preserves each app's own controls.
disableSerialization;
private _d=findDisplay 87000;
if (isNull _d || {missionNamespace getVariable ["SICS_deviceMode",""]!="PHONE"}) exitWith {};
{if ((ctrlIDC _x>=1800 && {ctrlIDC _x<1900}) || {ctrlIDC _x==1002}) then {ctrlDelete _x}} forEach allControls _d;
private _home=missionNamespace getVariable ["SICS_osApp","HOME"]=="HOME";
if (!_home) then {
    {
        private _id=ctrlIDC _x;
        if (ctrlShown _x && {isNull ctrlParentControlsGroup _x} && {!(_id in [2,3,4,5,6,7,8,90,91,92,93,94])} && {!(_id>=10 && {_id<=15})}) then {
            private _r=ctrlPosition _x;
            private _last=_x getVariable ["ATLAS_phonePlaced",[]];
            if (_r isEqualTo _last) then {_r=_x getVariable ["ATLAS_phoneBase",_r]} else {_x setVariable ["ATLAS_phoneBase",_r]};
            SICS_viewport params ["_vx","_vy","_vw","_vh"];
            private _rx=((_r select 0)-_vx)/_vw;private _rw=(_r select 2)/_vw;private _ry=((_r select 1)-_vy)/_vh;private _rh=(_r select 3)/_vh;
            if (_rx>=0.04 && {_rx+_rw<=0.97}) then {
                _r set [0,_vx+(0.12+(_rx-0.05)*0.92)*_vw];_r set [2,_rw*0.92*_vw];if (_ry>=0.13) then {_r set [1,_vy+(0.19+(_ry-0.13)*0.90)*_vh];_r set [3,_rh*0.90*_vh]};
                _x ctrlSetPosition _r;_x ctrlCommit 0;_x setVariable ["ATLAS_phonePlaced",_r];
            };
        };
    } forEach allControls _d;
};
{(_d displayCtrl _x) ctrlShow false} forEach [2,3,5,6,7,8,10,11,12,13,14,15,93,94];
private _status=["SICS_Text",1800,[0.045,0.077,0.91,0.045],""] call SICS_fnc_control;_status setVariable ["ATLAS_uiDecoration",true];_status ctrlSetBackgroundColor [0.005,0.012,0.017,1];
["SICS_Text",1801,[0.06,0.082,0.29,0.034],"SynapseOS  /  ATLAS"] call SICS_fnc_control;
["SICS_AppLabel",1002,[0.465,0.082,0.11,0.034],[dayTime,"HH:MM"] call BIS_fnc_timeToString] call SICS_fnc_control;
["SICS_AppLabel",1803,[0.73,0.082,0.21,0.034],groupId group player] call SICS_fnc_control;
private _header=["SICS_Header",1804,[0.045,0.122,0.91,0.055],""] call SICS_fnc_control;
_header setVariable ["ATLAS_uiDecoration",true];
private _name=if (_home) then {"APPLICATIONS"} else {if (SICS_osApp=="ATLAS") then {"ATLAS / "+SICS_tab} else {SICS_osApp}};
["SICS_Text",1805,[0.12,0.128,0.74,0.04],_name] call SICS_fnc_control;
private _rail=["SICS_Text",1806,[0.045,0.177,0.06,0.75],""] call SICS_fnc_control;_rail setVariable ["ATLAS_uiDecoration",true];_rail ctrlSetBackgroundColor [0.005,0.012,0.017,1];
private _nav=[["HOME","Apps"],["OVERVIEW","Map"],["MESSAGES","Chat"],["C2","Orders"],["REPORTS","Reports"],["ISR","ISR"],["SETTINGS","Settings"]];
{
    _x params ["_target","_label"];
    private _button=["SICS_Button",1810+_forEachIndex,[0.048,0.19+_forEachIndex*0.087,0.054,0.073],_label] call SICS_fnc_control;
    _button ctrlSetBackgroundColor (if ((_home && {_target=="HOME"}) || {!_home && {(_target==SICS_tab && {SICS_osApp=="ATLAS"}) || {_target==SICS_osApp}}}) then {[0.025,0.25,0.29,1]} else {[0.005,0.012,0.017,1]});
    _button ctrlSetTooltip _label;_button setVariable ["ATLAS_destination",[_target,""]];
    _button ctrlAddEventHandler ["ButtonClick",{((_this select 0) getVariable "ATLAS_destination") call SICS_fnc_phoneLaunch}];
} forEach _nav;
(_d displayCtrl 4) ctrlShow true;(_d displayCtrl 4) ctrlSetPosition ([0.90,0.128,0.04,0.04] call SICS_fnc_rect);(_d displayCtrl 4) ctrlCommit 0;
[_d] call SICS_fnc_fitText;
