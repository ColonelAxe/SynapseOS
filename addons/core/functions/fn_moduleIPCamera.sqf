params [["_logic",objNull],["_objects",[]],["_activated",true]];
if (!isServer || {isRemoteExecuted} || {is3DEN} || {!_activated} || {isNull _logic}) exitWith {};
private _side=[east,west,resistance,civilian] select (floor ((_logic getVariable ["cameraSide",1]) max 0 min 3));
private _name=_logic getVariable ["cameraName","IP Camera"];
private _fov=_logic getVariable ["cameraFov",0.72];
private _height=_logic getVariable ["cameraHeight",0.12];
private _targets=_objects select {!(_x isKindOf "Logic") && {!(_x isKindOf "Man")}};
if (_targets isEqualTo []) then {_targets=[_logic]};
{[_x,_side,_name,_fov,[0,0,_height]] call SICS_fnc_registerIPCamera} forEach _targets;
