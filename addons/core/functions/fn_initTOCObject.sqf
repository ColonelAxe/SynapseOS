// XEH entry point for original equipment, server only; never runs editor runtime loops.
params ["_object","_kind"];
if (!isServer || {is3DEN} || {isRemoteExecuted} || {isNull _object}) exitWith {};
if (_object getVariable ["ATLAS_tocInitScheduled",false]) exitWith {};_object setVariable ["ATLAS_tocInitScheduled",true];
if (_object isKindOf "ATLAS_IPCamera") then {_kind="IP"} else {if (_object isKindOf "ATLAS_TOCWorkstation" || {_object isKindOf "ATLAS_Projector"}) then {_kind="WORKSTATION"}};
waitUntil {sleep 0.1;time>0 || {isNull _object}};
sleep 0.5;
if (isNull _object || {!alive _object}) exitWith {};
private _index=floor ((_object getVariable ["ATLAS_objectSide",1]) max 0 min 3);
private _side=[east,west,resistance,civilian] select _index;
private _name=_object getVariable ["ATLAS_equipmentName",getText (configOf _object >> "displayName")];
if (_name=="") then {_name=getText (configOf _object >> "displayName")};
if (_kind=="IP") exitWith {
    if ((_object getVariable ["ATLAS_ipCamera",[]]) isEqualTo []) then {[_object,_side,_name,0.72,[0,0.21,0.21]] call SICS_fnc_registerIPCamera};
};
if (_kind=="WORKSTATION") exitWith {
    if !(_object getVariable ["SICS_toc",false]) then {[_object,_side,_name] call SICS_fnc_registerTOC};
    if (isNil {_object getVariable "ATLAS_tocSlots"}) then {
        _object setVariable ["ATLAS_tocSlots",[],true];_object setVariable ["ATLAS_autoMaster",true,true];
        ATLAS_tocMasters=missionNamespace getVariable ["ATLAS_tocMasters",[]];ATLAS_tocMasters pushBackUnique _object;publicVariable "ATLAS_tocMasters";
    };
};
if !(_object in (missionNamespace getVariable ["ATLAS_briefScreens",[]])) then {_object setVariable ["ATLAS_autoScreen",true,true];[_object,_side,0,_name] call SICS_fnc_briefingScreen};
