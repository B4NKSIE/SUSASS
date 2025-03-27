params ["_side"];
_permittedCPs = 4;
_currentCPs = 0;

  switch (missionNamespace getvariable "fnf_currenttier") do {
    case 0: {
            _permittedCPs = 1;
            };
    case 1: {
            _permittedCPs = 2;

            };
    case 2: {
            _permittedCPs = 3; 
            };
	case 3: {
            _permittedCPs = 4; 
            };		
    default {};
  	}; 

if (_side == EAST) then {
  If ((getMarkerColor "spawntext_1") == "colorOPFOR") then {_currentCPs = _currentCPs + 1};
  If ((getMarkerColor "spawntext_2") == "colorOPFOR") then {_currentCPs = _currentCPs + 1};
  If ((getMarkerColor "spawntext_3") == "colorOPFOR") then {_currentCPs = _currentCPs + 1};
  If ((getMarkerColor "spawntext_4") == "colorOPFOR") then {_currentCPs = _currentCPs + 1};

} else
{
  If ((getMarkerColor "spawntext_1") == "colorBLUFOR") then {_currentCPs = _currentCPs + 1};
  If ((getMarkerColor "spawntext_2") == "colorBLUFOR") then {_currentCPs = _currentCPs + 1};
  If ((getMarkerColor "spawntext_3") == "colorBLUFOR") then {_currentCPs = _currentCPs + 1};
  If ((getMarkerColor "spawntext_4") == "colorBLUFOR") then {_currentCPs = _currentCPs + 1};

};

if (_currentCPs < _permittedCPs) then {true} else {["<t align='center'>Your side already has the maximum permitted Control Points.</t>", "error", 7] call fnf_ui_fnc_notify;  false};
