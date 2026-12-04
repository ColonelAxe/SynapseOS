// Optional ACE deployment; scroll actions cover installations without ACE and camera pickup.
if (!hasInterface || {is3DEN} || {isNull player}) exitWith {};
if (isNil "ace_interact_menu_fnc_createAction" && {!(player getVariable ["ATLAS_deployAction",false])}) then {
    player setVariable ["ATLAS_deployAction",true];
    player addAction ["SynapseOS / Deploy IP camera",{[player,"DEPLOY"] remoteExecCall ["SICS_fnc_deployCamera",2]},nil,1.5,true,true,"","_this==_target && {'ATLAS_IPCameraKit' in items _this}"];
};
{
    if (!isNull _x && {player distance _x<30} && {!(_x getVariable ["ATLAS_pickupAction",false])} && {!isNil {_x getVariable "ATLAS_cameraOwnerUnit"}}) then {
        _x setVariable ["ATLAS_pickupAction",true];
        _x addAction ["SynapseOS / Pack camera",{params ["_target","_unit"];[_unit,"PICKUP",_target] remoteExecCall ["SICS_fnc_deployCamera",2]},nil,1.5,true,true,"","alive _target && {_this distance _target<3} && {(_target getVariable ['ATLAS_cameraOwnerUnit',objNull])==_this || {getPlayerUID _this!='' && {(_target getVariable ['ATLAS_cameraOwnerUID',''])==getPlayerUID _this}}}",3];
    };
} forEach (missionNamespace getVariable ["ATLAS_ipCameras",[]]);
