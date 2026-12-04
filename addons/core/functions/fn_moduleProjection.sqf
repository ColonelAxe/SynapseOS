// Projection is a shared room display workflow, using the existing server-validated TOC controls.
params [["_logic",objNull],["_objects",[]],["_activated",true],["_type","PROJECTOR"]];
if (!isServer || {isRemoteExecuted} || {is3DEN} || {!_activated} || {isNull _logic}) exitWith {};
private _class=["ATLAS_Projector","ATLAS_TOCWorkstation"] select (_type=="WORKSTATION");private _projectors=_objects select {_x isKindOf _class};
private _master=_projectors param [0,objNull];
if (isNull _master) exitWith {diag_log "ATLAS room: sync the required SynapseOS workstation/projector and up to four display surfaces."};
private _screens=_objects select {_x!=_master && {!(_x isKindOf "Logic")} && {count getObjectTextures _x>0}};
if (_screens isEqualTo []) exitWith {diag_log "ATLAS projection: no retexturable screen surfaces are synced."};
if (count _screens>4) exitWith {diag_log "ATLAS projection: maximum four surfaces per projector; use another projector for additional surfaces."};
ATLAS_projectionSequence=(missionNamespace getVariable ["ATLAS_projectionSequence",0])+1;
private _prefix="ATLAS_Projection_"+str ATLAS_projectionSequence;
private _names=[_prefix+"_Master"];missionNamespace setVariable [_names select 0,_master];
_logic setVariable ["masterDevice",_names select 0];
{
    private _name=_prefix+"_Screen"+str (_forEachIndex+1);_names pushBack _name;
    missionNamespace setVariable [_name,_x];_logic setVariable ["screen"+str (_forEachIndex+1),_name];
    _logic setVariable ["view"+str (_forEachIndex+1),1];
} forEach _screens;
[_logic,[],true] call SICS_fnc_moduleTOCSetup;
private _slots=+(_master getVariable ["ATLAS_tocSlots",[]]);
{_x set [1,format ["Surface %1 / %2",_x select 0,getText (configOf (_x select 2) >> "displayName")]]} forEach _slots;
_master setVariable ["ATLAS_tocSlots",_slots,true];
{missionNamespace setVariable [_x,nil]} forEach _names;
