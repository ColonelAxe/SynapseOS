{
    _x params ["_screen","_camera","_feed"];
    _feed params ["_source","_selection","_side","_kind"];
    private _allowed=side group player==_side && {if (_kind=="HELMET") then {side group _source==_side} else {if (_kind=="IP") then {(_source getVariable ["ATLAS_ipCamera",[sideUnknown]]) select 0==_side} else {side _source==_side}}}; if (!_allowed && {!isNull _camera}) then {_camera cameraEffect ["Terminate","Back",_x select 3];_screen setVariable ["ATLAS_tocInvalid",true]}; if (_allowed && {!isNull _camera} && {!isNull _source} && {alive _source}) then {
        private _position=if (_kind=="HELMET") then {ASLToAGL eyePos _source} else {if (_kind=="IP") then {_source modelToWorld ((_source getVariable ["ATLAS_ipCamera",[sideUnknown,"",0.72,[0,0,0.12]]]) select 3)} else {_source modelToWorld [0,-6,2.5]}};
        private _direction=if (_kind=="HELMET") then {eyeDirection _source} else {vectorDir _source};
        _camera camSetPos _position;
        _camera camSetTarget (_position vectorAdd (_direction vectorMultiply 100));
        _camera camCommit 0;
    };
} forEach (missionNamespace getVariable ["ATLAS_tocCameras",[]]);
