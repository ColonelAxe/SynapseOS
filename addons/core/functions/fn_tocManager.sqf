// SynapseOS TOC manager. Uses public room metadata; all mutations remain server validated.
disableSerialization;
params [["_action","BUILD"]];
private _d=findDisplay 87000;
if (isNull _d || {missionNamespace getVariable ["SICS_osApp",""]!="TOC_MANAGER"}) exitWith {};
private _make={params ["_class","_id","_rect",["_text",""]];[_class,_id,_rect,_text] call SICS_fnc_control};
if (_action=="BUILD") then {
    {if (ctrlIDC _x>=3000 && {ctrlIDC _x<3300}) then {ctrlDelete _x}} forEach allControls _d;
    ["SICS_Header",3000,[0.06,0.16,0.88,0.055],"TOC / ROOMS & DISPLAYS"] call _make;
    ["SICS_Text",3001,[0.06,0.225,0.27,0.035],"REGISTERED ROOMS"] call _make;
    private _list=["SICS_List",3002,[0.06,0.27,0.27,0.55]] call _make;
    _list ctrlAddEventHandler ["LBSelChanged",{if !(findDisplay 87000 getVariable ["ATLAS_managerUpdating",false]) then {["UPDATE"] call SICS_fnc_tocManager}}];
    private _refresh=["SICS_Button",3003,[0.06,0.845,0.27,0.05],"Refresh rooms"] call _make;
    _refresh ctrlAddEventHandler ["ButtonClick",{(findDisplay 87000 displayCtrl 3002) setVariable ["ATLAS_signature",[]];["UPDATE"] call SICS_fnc_tocManager}];
    ["SICS_Text",3004,[0.36,0.84,0.57,0.06],"Select a room. Control requires being within 5 metres of its workstation."] call _make;
    _d setVariable ["ATLAS_managerSelected",""];
};
private _rooms=(missionNamespace getVariable ["ATLAS_tocMasters",[]]) select {!isNull _x && {alive _x} && {(_x getVariable ["SICS_side",sideUnknown])==side group player}};
private _signature=_rooms apply {[netId _x,_x getVariable ["SICS_name",getText (configOf _x >> "displayName")]]};
private _list=_d displayCtrl 3002;
if (isNull _list) exitWith {};
if (_signature isNotEqualTo (_list getVariable ["ATLAS_signature",[]])) then {
    private _previous=_list lbData lbCurSel _list;
    _d setVariable ["ATLAS_managerUpdating",true];lbClear _list;
    {private _row=_list lbAdd (_x select 1);_list lbSetData [_row,_x select 0];if ((_x select 0)==_previous) then {_list lbSetCurSel _row}} forEach _signature;
    if (lbCurSel _list<0 && {lbSize _list>0}) then {_list lbSetCurSel 0};
    _list setVariable ["ATLAS_signature",_signature];_d setVariable ["ATLAS_managerUpdating",false];
};
private _master=objectFromNetId (_list lbData lbCurSel _list);
private _slots=if (isNull _master) then {[]} else {_master getVariable ["ATLAS_tocSlots",[]]};
private _selected=[netId _master,_slots];
if (_selected isNotEqualTo (_d getVariable ["ATLAS_managerSelected",[]])) then {
    {if (ctrlIDC _x>=3100 && {ctrlIDC _x<3300}) then {ctrlDelete _x}} forEach allControls _d;
    _d setVariable ["ATLAS_managerSelected",_selected];_d setVariable ["ATLAS_managerNeedsReflow",true];
    if (isNull _master) then {
        ["SICS_Text",3100,[0.36,0.30,0.57,0.25],"NO TOC ROOMS REGISTERED\nPlace TOC Setup or Projection Link in Eden and assign your workstation and screens."] call _make;
    } else {
        ["SICS_Header",3100,[0.36,0.225,0.57,0.05],_master getVariable ["SICS_name","TOC"]] call _make;
if (_slots isEqualTo []) then {["SICS_Text",3101,[0.36,0.30,0.57,0.20],"No displays are assigned. In Eden sync this workstation and your screens to TOC / Synced Equipment Setup."] call _make};
        {
            _x params ["_slot","_name","_screen"];
            private _id=3110+_forEachIndex*10;private _y=0.30+_forEachIndex*0.12;
            ["SICS_Text",_id,[0.36,_y,0.57,0.035],_name] call _make;
            private _map=["SICS_Button",_id+1,[0.36,_y+0.04,0.095,0.05],"Map"] call _make;
            _map setVariable ["ATLAS_screen",_screen];
            _map ctrlAddEventHandler ["ButtonClick",{private _s=(_this select 0) getVariable "ATLAS_screen";[player,_s,objNull,"MAP"] remoteExecCall ["SICS_fnc_tocSelect",2];["OPEN",_s] call SICS_fnc_tocMap}];
            private _standby=["SICS_Button",_id+2,[0.465,_y+0.04,0.115,0.05],"Standby"] call _make;
            _standby setVariable ["ATLAS_screen",_screen];_standby ctrlAddEventHandler ["ButtonClick",{[player,(_this select 0) getVariable "ATLAS_screen",objNull,"STANDBY"] remoteExecCall ["SICS_fnc_tocSelect",2]}];
            ["SICS_Combo",_id+3,[0.59,_y+0.04,0.255,0.05]] call _make;
            private _set=["SICS_Button",_id+4,[0.855,_y+0.04,0.075,0.05],"Set"] call _make;
            _set setVariable ["ATLAS_screen",_screen];_set setVariable ["ATLAS_combo",_id+3];
            _set ctrlAddEventHandler ["ButtonClick",{private _b=_this select 0;private _combo=(ctrlParent _b) displayCtrl (_b getVariable "ATLAS_combo");private _source=(_combo getVariable ["ATLAS_sources",[]]) param [lbCurSel _combo,[]];if (_source isNotEqualTo []) then {[player,_b getVariable "ATLAS_screen",_source select 0,_source select 1] remoteExecCall ["SICS_fnc_tocSelect",2]}}];
        } forEach _slots;
    };
};
if (_action!="BUILD" && {_d getVariable ["ATLAS_managerNeedsReflow",false]}) then {_d setVariable ["ATLAS_managerNeedsReflow",false];[] call SICS_fnc_phoneShell};
private _canControl=!isNull _master && {alive _master} && {alive player} && {player distance _master<=5};
private _sources=[[objNull,"ISR","Awaiting source"]]+([] call SICS_fnc_isrSources);
{
    _x params ["_slot","_name","_screen"];
    private _id=3110+_forEachIndex*10;
    private _feed=_screen getVariable ["ATLAS_tocFeed",[]];
    private _kind=_feed param [3,"STANDBY"];private _source=_feed param [0,objNull];
    private _label=format ["%1 / %2 / %3",_slot,_name,_kind];
    (_d displayCtrl _id) ctrlSetText _label;(_d displayCtrl _id) ctrlSetTooltip _label;
    for "_i" from 1 to 4 do {(_d displayCtrl (_id+_i)) ctrlEnable (_canControl && {!isNull _screen} && {alive _screen})};
    private _combo=_d displayCtrl (_id+3);
    if (_sources isNotEqualTo (_combo getVariable ["ATLAS_sources",[]])) then {
        private _old=(_combo getVariable ["ATLAS_sources",[]]) param [lbCurSel _combo,[]];
        lbClear _combo;{_combo lbAdd (_x select 2)} forEach _sources;
        private _index=_sources find _old;if (_index<0) then {_index=_sources findIf {(_x select 0)==_source && {(_x select 1)==_kind}}};
        _combo lbSetCurSel (_index max 0);_combo setVariable ["ATLAS_sources",_sources];
    };
} forEach _slots;
(_d displayCtrl 3004) ctrlSetText (if (_rooms isEqualTo []) then {"No same-side rooms available. Configure TOC Setup in Eden."} else {if (_canControl) then {"LOCAL CONTROL / choose Map, a live source, or Standby for each display."} else {"VIEW ONLY / move within 5 metres of the selected workstation to control displays."}});
if (_action=="BUILD") then {[] call SICS_fnc_appHeader};
