// Server-only deployment transaction. No client-supplied position or asset class.
if (!isServer || {is3DEN}) exitWith {};
params [["_unit",objNull,[objNull]],["_action","DEPLOY",[""]],["_camera",objNull,[objNull]]];
if (isNull _unit || {!alive _unit} || {isRemoteExecuted && {remoteExecutedOwner!=owner _unit || {!isPlayer _unit}}}) exitWith {};
private _notice={params ["_text"];["NOTICE",_text] remoteExecCall ["SICS_fnc_receive",owner _unit]};
private _last=_unit getVariable ["ATLAS_deployTime",-10];if (diag_tickTime-_last<1) exitWith {};
_unit setVariable ["ATLAS_deployTime",diag_tickTime];
if (_action=="PICKUP") exitWith {
    if (isNull _camera || {!alive _camera} || {_unit distance _camera>3} || {!(_camera isKindOf "ATLAS_IPCamera")} || {isNil {_camera getVariable "ATLAS_cameraOwnerUnit"}}) exitWith {};
    private _uid=getPlayerUID _unit;
    if (_camera getVariable ["ATLAS_cameraOwnerUnit",objNull]!=_unit && {_uid=="" || {_camera getVariable ["ATLAS_cameraOwnerUID",""]!=_uid}}) exitWith {["Only the camera's deploying operator may pack it."] call _notice};
    if !(_unit canAdd "ATLAS_IPCameraKit") exitWith {["Make inventory space for the camera kit first."] call _notice};
    _unit addItem "ATLAS_IPCameraKit";
    ATLAS_ipCameras=(missionNamespace getVariable ["ATLAS_ipCameras",[]])-[_camera];publicVariable "ATLAS_ipCameras";
    deleteVehicle _camera;["IP camera packed."] call _notice;
};
if (_action!="DEPLOY" || {vehicle _unit!=_unit}) exitWith {};
if !("ATLAS_IPCameraKit" in items _unit) exitWith {};
if !(["ipCamera",true] call SICS_fnc_policy) exitWith {["Fixed cameras are disabled by mission policy."] call _notice};
private _cameras=(missionNamespace getVariable ["ATLAS_ipCameras",[]]) select {!isNull _x && {alive _x}};
if (count _cameras>=32) exitWith {["Camera limit reached; kit retained."] call _notice};
private _position=_unit modelToWorld [0,1.3,0];
if (surfaceIsWater _position) exitWith {["Deploy the camera on a dry surface."] call _notice};
private _object=createVehicle ["ATLAS_IPCamera",_position,[],0,"CAN_COLLIDE"];
if (isNull _object) exitWith {["Camera deployment failed; kit retained."] call _notice};
_object setPosATL _position;_object setDir getDir _unit;
// This validated RPC writes fixed metadata directly. The trusted registration API rejects remote contexts.
_object setVariable ["ATLAS_ipCamera",[side group _unit,(format ["%1 / Field camera",groupId group _unit]) select [0,48],0.72,[0,0.21,0.21]],true];
_cameras pushBackUnique _object;ATLAS_ipCameras=_cameras;publicVariable "ATLAS_ipCameras";
_unit removeItem "ATLAS_IPCameraKit";
_object setVariable ["ATLAS_cameraOwnerUnit",_unit,true];_object setVariable ["ATLAS_cameraOwnerUID",getPlayerUID _unit,true];
["IP camera deployed. Select it from ISR or TOC Manager."] call _notice;
