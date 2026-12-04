// Trusted mission API. Registers a fixed camera without networking outside Arma.
params [["_object",objNull,[objNull]],["_side",west,[west]],["_name","IP Camera",[""]],["_fov",0.72,[0]],["_offset",[0,0,0.12],[[]]]];
if (!isServer || {isRemoteExecuted} || {is3DEN} || {isNull _object} || {_object isKindOf "Man"} || {!alive _object} || {!(_side in [west,east,resistance,civilian])}) exitWith {false};
if (count _name<1 || {count _name>48} || {!finite _fov} || {_fov<0.1} || {_fov>1.5} || {count _offset!=3} || {!(_offset isEqualTypeAll 0)} || {_offset findIf {!finite _x || {abs _x>10}}>=0}) exitWith {false};
private _cameras=(missionNamespace getVariable ["ATLAS_ipCameras",[]]) select {!isNull _x && {alive _x}};
if (count _cameras>=32 && {!(_object in _cameras)}) exitWith {false};
_object setVariable ["ATLAS_ipCamera",[_side,_name,_fov,+_offset],true];
_cameras pushBackUnique _object;ATLAS_ipCameras=_cameras;publicVariable "ATLAS_ipCameras";
true
