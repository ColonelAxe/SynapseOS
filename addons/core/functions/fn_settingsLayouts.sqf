// Local layout presets remain usable while Operations is parked.
disableSerialization;
private _d=findDisplay 87000;if (isNull _d) exitWith {};
["SICS_Header",2100,[0.07,0.19,0.86,0.055],"MY LAYOUTS / LOCAL PRESETS"] call SICS_fnc_control;
private _list=["SICS_List",2101,[0.07,0.27,0.42,0.48]] call SICS_fnc_control;
{private _row=_list lbAdd _x;_list lbSetData [_row,_x]} forEach (["LIST"] call SICS_fnc_workspace);
["SICS_Edit",2102,[0.53,0.27,0.40,0.06],"My field layout"] call SICS_fnc_control;
_list ctrlAddEventHandler ["LBSelChanged",{params ["_list","_index"];(findDisplay 87000 displayCtrl 2102) ctrlSetText (_list lbData _index);findDisplay 87000 setVariable ["ATLAS_deleteLayout",false]}];
["SICS_Text",2103,[0.53,0.55,0.40,0.20],"Presets save local display preferences and the current map view. Mission permissions and server data are not changed."] call SICS_fnc_control;
{
    _x params ["_id","_rect","_label","_action"];
    private _b=["SICS_Button",_id,_rect,_label] call SICS_fnc_control;
    _b setVariable ["ATLAS_layoutAction",_action];
    _b ctrlAddEventHandler ["ButtonClick",{
        private _b=_this select 0;private _d=ctrlParent _b;private _action=_b getVariable "ATLAS_layoutAction";
        private _name=trim ctrlText (_d displayCtrl 2102);
        if (_action=="DELETE" && {!(_d getVariable ["ATLAS_deleteLayout",false])}) exitWith {_d setVariable ["ATLAS_deleteLayout",true];_b ctrlSetText "Confirm delete"};
        if ([_action,_name] call SICS_fnc_workspace) then {["WORKSPACES"] call SICS_fnc_settings};
    }];
} forEach [[2104,[0.53,0.37,0.18,0.06],"Save","SAVE"],[2105,[0.74,0.37,0.19,0.06],"Apply","APPLY"],[2106,[0.53,0.46,0.40,0.06],"Delete saved preset","DELETE"]];
[] call SICS_fnc_appHeader;
