params ["_source","_kind"];
private _permission=[switch (_kind) do {case "HELMET":{"helmet"};case "IP":{"ipCamera"};default {"drone"}},true] call SICS_fnc_policy;
if (!_permission) exitWith {hint "This sensor type is disabled by the mission.";false};
private _sources=[] call SICS_fnc_isrSources;
if (isNull _source || {(_sources findIf {(_x select 0)==_source && {(_x select 1)==_kind}})<0}) exitWith {hint "That feed is no longer available to your side.";false};
[] call SICS_fnc_stopCamera;
ATLAS_streamSource=_source;ATLAS_streamKind=_kind;
private _generation=missionNamespace getVariable ["ATLAS_streamGeneration",0];
ATLAS_streamHandle=[_source,_kind,_generation] spawn {
    params ["_source","_kind","_generation"];
    private _camera="camera" camCreate (getPos _source);
    if (isNull _camera) exitWith {(findDisplay 87000 displayCtrl 112) ctrlSetText "Camera unavailable."};
    missionNamespace setVariable ["ATLAS_isrCamera",_camera];
    _camera cameraEffect ["Internal","Back","SICS_ISR"];
    _camera camSetFov (if (_kind=="IP") then {(_source getVariable ["ATLAS_ipCamera",[sideUnknown,"",0.72]]) select 2} else {0.72});
    _camera camCommit 0;
    (findDisplay 87000 displayCtrl 112) ctrlSetText (switch (_kind) do {case "HELMET":{"CONNECTING / HELMET CAMERA"};case "IP":{"CONNECTING / IP CAMERA"};default {"CONNECTING / UAV CAMERA"}});
    waitUntil {
        sleep 0.05;
        if (isNull _source || {!alive _source} || {_generation!=ATLAS_streamGeneration} || {isNull findDisplay 87000} || {SICS_osApp!="ATLAS"} || {SICS_tab!="ISR"}) exitWith {true};
        private _position=if (_kind=="HELMET") then {ASLToAGL eyePos _source} else {if (_kind=="IP") then {_source modelToWorld ((_source getVariable ["ATLAS_ipCamera",[sideUnknown,"",0.72,[0,0,0.12]]]) select 3)} else {_source modelToWorld [0,-6,2.5]}};
        private _target=if (_kind=="HELMET") then {_position vectorAdd ((eyeDirection _source) vectorMultiply 100)} else {_position vectorAdd ((vectorDir _source) vectorMultiply 100)};
        _camera camSetPos _position;
        _camera camSetTarget _target;
        _camera camCommit 0;
        false
    };
    _camera cameraEffect ["Terminate","Back","SICS_ISR"];
    camDestroy _camera;
    if (_generation==ATLAS_streamGeneration) then {
        missionNamespace setVariable ["ATLAS_isrCamera",objNull];
        SICS_cameraActive=false;
        if (!isNull findDisplay 87000 && {SICS_tab=="ISR"}) then {(findDisplay 87000 displayCtrl 112) ctrlSetText "STREAM ENDED / source unavailable"};
    };
};
SICS_cameraActive=true;
true
