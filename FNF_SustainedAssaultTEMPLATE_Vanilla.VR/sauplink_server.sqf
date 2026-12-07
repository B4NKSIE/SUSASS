_term = param [0];
_attackers = param [1];
_defenders = param [2];

//Init vars
_hackedObjectives = 0;
_term1Counted = false;
_term2Counted = false;
_term3Counted = false;
fnf_term1Hacking = false;
fnf_term2Hacking = false;
fnf_term3Hacking = false;
fnf_term4Hacking = false;
fnf_term5Hacking = false;
_terminalHackTime = 90;
fnf_term1Time = _terminalHackTime;
fnf_term2Time = _terminalHackTime;
fnf_term3Time = _terminalHackTime;
fnf_term4Time = _terminalHackTime;
fnf_term5Time = _terminalHackTime;
_terminaltimeout = 599;
fnf_term1Timeout = _terminaltimeout;
fnf_term2Timeout = _terminaltimeout;
fnf_term3Timeout = _terminaltimeout;
fnf_term4Timeout = _terminaltimeout;
fnf_term5Timeout = _terminaltimeout;

_term hideObjectGlobal false;

_termMarkSetup = {
  _mark = "";
  _markColor = switch (_defenders) do {
      case east: {"ColorEAST"};
      case west: {"ColorWEST"};
      case independent: {"ColorGUER"};
      default {"ColorCIV"};
    };
  switch (_this) do {
    case term1: {
      _mark = createMarker ["term1Mark",getPos term1];
      _mark setMarkerText "Terminal 1";
      _mark setMarkerColor _markColor;
    };
    case term2: {
      _mark = createMarker ["term2Mark",getPos term2];
      _mark setMarkerText "Terminal 2";
      _mark setMarkerColor _markColor;
    };
    case term3: {
      _mark = createMarker ["term3Mark",getPos term3];
      _mark setMarkerText "Terminal 3";
      _mark setMarkerColor _markColor;
    };
	case term4: {
      _mark = createMarker ["term4Mark",getPos term4];
      _mark setMarkerText "Terminal 4";
      _mark setMarkerColor _markColor;
    };
	case term5: {
      _mark = createMarker ["term5Mark",getPos term5];
      _mark setMarkerText "Terminal 5";
      _mark setMarkerColor _markColor;
    };
  };

  _mark setMarkerType "mil_dot";
};

_termTaskSetup = {
  _side = _this select 1;
  _taskID = _this select 2;
  _time = 0;
  _title = "";
  _mark = "";

  switch (_term) do {
    case term1: {_time = fnf_term1Time; _mark = "term1Mark"};
    case term2: {_time = fnf_term2Time; _mark = "term2Mark"};
    case term3: {_time = fnf_term3Time; _mark = "term3Mark"};
	case term4: {_time = fnf_term4Time; _mark = "term4Mark"};
	case term5: {_time = fnf_term5Time; _mark = "term5Mark"};
  };

  switch (_side) do {
    case _attackers: {_title = "Complete the Powerplay Objective"};
    case _defenders: {_title = "Defend the Powerplay Objective"};
  };

  [_side,_taskID,[format ["%1 second hack time",_time],_title,_mark],_term,"AUTOASSIGNED"] call BIS_fnc_taskCreate;

  missionNamespace setvariable ["fnf_terminalCountdown", " Safe", true];
};

private _terminals = [];


  switch (_term) do {
    case term1: {
		[_term, _attackers, "attackTask1"] call _termTaskSetup;
		[_term, _defenders, "defendTask1"] call _termTaskSetup;
    };
    case term2: {
		[_term, _attackers, "attackTask2"] call _termTaskSetup;
		[_term, _defenders, "defendTask2"] call _termTaskSetup;
    };
    case term3: {
		[_term, _attackers, "attackTask3"] call _termTaskSetup;
		[_term, _defenders, "defendTask3"] call _termTaskSetup;
    };
	case term4: {
		[_term, _attackers, "attackTask4"] call _termTaskSetup;
		[_term, _defenders, "defendTask4"] call _termTaskSetup;
    };
	case term5: {
		[_term, _attackers, "attackTask5"] call _termTaskSetup;
		[_term, _defenders, "defendTask5"] call _termTaskSetup;
    };
  };

fnf_specObjectives = _terminals;
publicVariable "fnf_specObjectives";

_hackComplete = {
  _term = _this select 0;
  _sidetoaddpoints = _this select 1;
  _term remoteExec ["removeAllActions", 0, false];


  switch (_term) do {
    case term1: {
      fnf_term1Hacking = false;
      fnf_term1Time = 99;
      ["defendTask1", "FAILED", true] call BIS_fnc_taskSetState;
      ["attackTask1", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      "term1Mark" remoteExec ["deleteMarkerLocal",0,true];
      fnf_term1Timeout = 9999;
    };
    case term2: {
      fnf_term2Hacking = false;
      fnf_term2Time = 99;
      ["defendTask2", "FAILED", true] call BIS_fnc_taskSetState;
      ["attackTask2", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      "term2Mark" remoteExec ["deleteMarkerLocal",0,true];
      fnf_term2Timeout = 9999;
    };
    case term3: {
      fnf_term3Hacking = false;
      fnf_term3Time = 99;
      ["defendTask3", "FAILED", true] call BIS_fnc_taskSetState;
      ["attackTask3", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      "term3Mark" remoteExec ["deleteMarkerLocal",0,true];
      fnf_term3Timeout = 9999;
    };
	case term4: {
      fnf_term4Hacking = false;
      fnf_term4Time = 99;
      ["defendTask4", "FAILED", true] call BIS_fnc_taskSetState;
      ["attackTask4", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      "term4Mark" remoteExec ["deleteMarkerLocal",0,true];
      fnf_term4Timeout = 9999;
    };
	case term5: {
      fnf_term5Hacking = false;
      fnf_term5Time = 9999;
      ["defendTask5", "FAILED", true] call BIS_fnc_taskSetState;
      ["attackTask5", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      "term5Mark" remoteExec ["deleteMarkerLocal",0,true];
      fnf_term5Timeout = 9999;
    };
  };

  playSound3D [getMissionPath "description\sound\bomb_alarm.ogg", _term, false, getposasl _term, 1, 1, 250];
  [_sidetoaddpoints, 150] call BIS_fnc_respawnTickets;
  uiSleep 12;
  
  "Bo_GBU12_LGB" createVehicle (getposATL _term);
  _term hideObjectGlobal true;
  _powerplayend = true;
  
};

_hackTimeout = {
  _term = _this;
  _term remoteExec ["removeAllActions", 0, false];


  switch (_term) do {
    case term1: {
      fnf_term1Hacking = false;
      fnf_term1Time = 99;
      ["defendTask1", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      ["attackTask1", "FAILED", true] call BIS_fnc_taskSetState;
      "term1Mark" remoteExec ["deleteMarkerLocal",0,true];
    };
    case term2: {
      fnf_term2Hacking = false;
      fnf_term2Time = 99;
      ["defendTask2", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      ["attackTask2", "FAILED", true] call BIS_fnc_taskSetState;
      "term2Mark" remoteExec ["deleteMarkerLocal",0,true];
    };
    case term3: {
      fnf_term3Hacking = false;
      fnf_term3Time = 99;
      ["defendTask3", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      ["attackTask3", "FAILED", true] call BIS_fnc_taskSetState;
      "term3Mark" remoteExec ["deleteMarkerLocal",0,true];
    };
	case term4: {
      fnf_term4Hacking = false;
      fnf_term4Time = 99;
      ["defendTask4", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      ["attackTask4", "FAILED", true] call BIS_fnc_taskSetState;
      "term4Mark" remoteExec ["deleteMarkerLocal",0,true];
    };
	case term5: {
      fnf_term5Hacking = false;
      fnf_term5Time = 99;
      ["defendTask5", "SUCCEEDED", true] call BIS_fnc_taskSetState;
      ["attackTask5", "FAILED", true] call BIS_fnc_taskSetState;
      "term5Mark" remoteExec ["deleteMarkerLocal",0,true];
    };
  };

  _term hideObjectGlobal true;
  _powerplayend = true;

};

fnf_serverTerminalAction = {
  _term = _this select 0;
  _hacking = _this select 1;
  _message = "";

  switch (_term) do {
    case term1: {_message = "Terminal 1"};
    case term2: {_message = "Terminal 2"};
    case term3: {_message = "Terminal 3"};
	  case term4: {_message = "Terminal 4"};
	  case term5: {_message = "Terminal 5"};
  };

  switch (_hacking) do {
    case true: {
      [_term,3] remoteExec ["BIS_fnc_DataTerminalAnimate",0,true];
      switch (_term) do {
        case term1: {
          missionNamespace setVariable ["fnf_term1Hacking", true, true];
        };
        case term2: {
          missionNamespace setVariable ["fnf_term2Hacking", true, true];
        };
        case term3: {
          missionNamespace setVariable ["fnf_term3Hacking", true, true];
        };
		case term4: {
          missionNamespace setVariable ["fnf_term4Hacking", true, true];
        };
		case term5: {
          missionNamespace setVariable ["fnf_term5Hacking", true, true];
        };
      };
      [format ["%1 hack started!", _message]] remoteExec ["fnf_fnc_hintThenClear", 0];
    };
    case false: {
      [_term,0] remoteExec ["BIS_fnc_DataTerminalAnimate",0,true];
      switch (_term) do {
        case term1: {
          missionNamespace setVariable ["fnf_term1Hacking", false, true];
        };
        case term2: {
          missionNamespace setVariable ["fnf_term2Hacking", false, true];
        };
        case term3: {
          missionNamespace setVariable ["fnf_term3Hacking", false, true];
        };
		case term4: {
          missionNamespace setVariable ["fnf_term4Hacking", false, true];
        };
		case term5: {
          missionNamespace setVariable ["fnf_term5Hacking", false, true];
        };
      };
      [format ["%1 hack paused!", _message]] remoteExec ["fnf_fnc_hintThenClear", 0];
    };
  };
};

//waitUntil {fnf_term1Hacking || fnf_term2Hacking || fnf_term3Hacking};

sleep 3;

_powerplayend = false;

while {!_powerplayend} do {
  _hackString = "";
  _timeoutString = "";

  switch (_term) do {
    case term1: {    if (fnf_term1Hacking) then {
      if (fnf_term1Time > 0) then {
        fnf_term1Time = fnf_term1Time - 1;
        //_hackString = _hackString + "Terminal 1 time remaining: " + ([fnf_term1Time, "MM:SS"] call BIS_fnc_secondsToString) + "\n";
        _hackString = _hackString + ([fnf_term1Time, "MM:SS"] call BIS_fnc_secondsToString)
      } else {
        _hackString = _hackString + "";
      };
    };};
    case term2: { if (fnf_term2Hacking) then {
      fnf_term2Time = fnf_term2Time - 1;
      if (fnf_term2Time > 0) then {
        _hackString = _hackString + ([fnf_term2Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _hackString = _hackString + "";
      };
    };};
    case term3: {if (fnf_term3Hacking) then {
      fnf_term3Time = fnf_term3Time - 1;
      if (fnf_term3Time > 0) then {
        _hackString = _hackString + ([fnf_term3Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _hackString = _hackString + "";
      };
    };};
	  case term4: {if (fnf_term4Hacking) then {
      fnf_term4Time = fnf_term4Time - 1;
      if (fnf_term4Time > 0) then {
        _hackString = _hackString  + ([fnf_term4Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _hackString = _hackString + "";	
      };
    };};
	  case term5: {if (fnf_term5Hacking) then {
      fnf_term5Time = fnf_term5Time - 1;
      if (fnf_term5Time > 0) then {
        _hackString = _hackString + ([fnf_term5Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _hackString = _hackString + "";
      };
    }; };
  };


  switch (_term) do {
    case term1: { 	if !(isObjectHidden term1) then {
      fnf_term1Timeout = fnf_term1Timeout - 1;
      if ((fnf_term1Timeout  - fnf_term1Time > 0) && (fnf_term1Timeout < 9000)) then {
        //_timeoutString = _timeoutString + "Powerplay 1 time remaining: " + ([fnf_term1Timeout - fnf_term1Time, "MM:SS"] call BIS_fnc_secondsToString) + "\n";
        _timeoutString = _timeoutString + ([fnf_term1Timeout - fnf_term1Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _timeoutString = _timeoutString + "";
        missionNamespace setvariable ["fnf_powerplayActive", false, true];
      };
  };};
    case term2: {  if !(isObjectHidden term2) then {
      fnf_term2Timeout = fnf_term2Timeout - 1;
      if ((fnf_term2Timeout  - fnf_term2Time > 0) && (fnf_term2Timeout < 9000)) then {
        _timeoutString = _timeoutString + ([fnf_term2Timeout - fnf_term2Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _timeoutString = _timeoutString + "";
        missionNamespace setvariable ["fnf_powerplayActive", false, true];
      };
  };};
    case term3: { if !(isObjectHidden term3) then {
      fnf_term3Timeout = fnf_term3Timeout - 1;
      if ((fnf_term3Timeout  - fnf_term3Time > 0) && (fnf_term3Timeout < 9000)) then {
        _timeoutString = _timeoutString  + ([fnf_term3Timeout - fnf_term3Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _timeoutString = _timeoutString + "";
        missionNamespace setvariable ["fnf_powerplayActive", false, true];
      };
  };};
	  case term4: {  if !(isObjectHidden term4) then {
      fnf_term4Timeout = fnf_term4Timeout - 1;
      if ((fnf_term4Timeout  - fnf_term4Time > 0) && (fnf_term4Timeout < 9000)) then {
        _timeoutString = _timeoutString + ([fnf_term4Timeout - fnf_term4Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _timeoutString = _timeoutString + "";
        missionNamespace setvariable ["fnf_powerplayActive", false, true];
      };
  };};
	  case term5: {if !(isObjectHidden term5) then {
      fnf_term5Timeout = fnf_term5Timeout - 1;
      if ((fnf_term5Timeout - fnf_term5Time > 0) && (fnf_term5Timeout < 9000)) then {
        _timeoutString = _timeoutString  + ([fnf_term5Timeout - fnf_term5Time, "MM:SS"] call BIS_fnc_secondsToString);
      } else {
        _timeoutString = _timeoutString + "";
        missionNamespace setvariable ["fnf_powerplayActive", false, true];
      };
  };
  };
  };


  if !(_hackString isEqualTo "") then {
    //_hackString remoteExec ["hintSilent", 0, false];
    missionNamespace setvariable ["fnf_terminalCountdown", _hackString, true];
  };
  

  switch (_term) do {
    case term1: {
     if (!(_timeoutString isEqualTo "") && !(fnf_term1Hacking)) then {
    //_timeoutString remoteExec ["hintSilent", 0, false];
    missionNamespace setvariable ["fnf_powerplayCountdown", _timeoutString, true];
    };};
    case term2: {
     if (!(_timeoutString isEqualTo "") && !(fnf_term2Hacking)) then {
    missionNamespace setvariable ["fnf_powerplayCountdown", _timeoutString, true];
    };};
    case term3: {
     if (!(_timeoutString isEqualTo "") && !(fnf_term3Hacking)) then {
    missionNamespace setvariable ["fnf_powerplayCountdown", _timeoutString, true];
    };};
	  case term4: {
     if (!(_timeoutString isEqualTo "") && !(fnf_term4Hacking)) then {
    missionNamespace setvariable ["fnf_powerplayCountdown", _timeoutString, true];
    };};
	  case term5: {
     if (!(_timeoutString isEqualTo "") && !(fnf_term5Hacking)) then {
    missionNamespace setvariable ["fnf_powerplayCountdown", _timeoutString, true];
    };};
  };

  switch (_term) do {
    case term1: {if (fnf_term1Hacking) then {
    if ((fnf_term1Time % 5 == 0 || fnf_term1Time <= 10) && fnf_term1Time > 0) then {
      playSound3D ["A3\Sounds_F\sfx\alarm.wss", term1, false, getposasl term1, 0.6, 1, 175];
    };
  };};
    case term2: {if (fnf_term2Hacking) then {
    if ((fnf_term2Time % 5 == 0 || fnf_term2Time <= 10) && fnf_term2Time > 0) then {
      playSound3D ["A3\Sounds_F\sfx\alarm.wss", term2, false, getposasl term2, 0.6, 1, 175];
    };
  };};
    case term3: {if (fnf_term3Hacking) then {
    if ((fnf_term3Time % 5 == 0 || fnf_term3Time <= 10) && fnf_term3Time > 0) then {
      playSound3D ["A3\Sounds_F\sfx\alarm.wss", term3, false, getposasl term3, 0.6, 1, 175];
    };
  };};
	  case term4: { if (fnf_term4Hacking) then {
    if ((fnf_term4Time % 5 == 0 || fnf_term4Time <= 10) && fnf_term4Time > 0) then {
      playSound3D ["A3\Sounds_F\sfx\alarm.wss", term4, false, getposasl term4, 0.6, 1, 175];
    };
  };};
	case term5: { 
  if (fnf_term5Hacking) then {
    if ((fnf_term5Time % 5 == 0 || fnf_term5Time <= 10) && fnf_term5Time > 0) then {
      playSound3D ["A3\Sounds_F\sfx\alarm.wss", term4, false, getposasl term5, 0.6, 1, 175];
    };
  };};
  };
 
 switch (_term) do {
    case term1: {
                  if (fnf_term1Time <= 0) then {
                    powerplayend = true;
                    "powerplay_end" remoteExec ["playSound", allPlayers]; [term1, _attackers] spawn _hackComplete; 
                    uisleep 2; "powerplay_losingwin" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winninglose" remoteExec ["playSound", allPlayers select {side _x == _defenders}];}; 
                    
                  if (fnf_term1Timeout <= 0) then {
                    _powerplayend = true;"powerplay_end" remoteExec ["playSound", allPlayers]; 
                    term1 spawn _hackTimeout;
                    uisleep 2; "powerplay_losinglose" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winningwin" remoteExec ["playSound", allPlayers select {side _x == _defenders}];
                  };
                };
    case term2: {
                 if (fnf_term2Time <= 0) then {
                    powerplayend = true;
                    "powerplay_end" remoteExec ["playSound", allPlayers]; [term2, _attackers] spawn _hackComplete; 
                    uisleep 2; "powerplay_losingwin" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winninglose" remoteExec ["playSound", allPlayers select {side _x == _defenders}];}; 
                    
                  if (fnf_term2Timeout <= 0) then {
                    _powerplayend = true;"powerplay_end" remoteExec ["playSound", allPlayers]; 
                    term2 spawn _hackTimeout;
                    uisleep 2; "powerplay_losinglose" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winningwin" remoteExec ["playSound", allPlayers select {side _x == _defenders}];
                  };
                };
    case term3: {
                  if (fnf_term3Time <= 0) then {
                    powerplayend = true;
                    "powerplay_end" remoteExec ["playSound", allPlayers]; [term3, _attackers] spawn _hackComplete; 
                    uisleep 2; "powerplay_losingwin" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winninglose" remoteExec ["playSound", allPlayers select {side _x == _defenders}];}; 
                    
                  if (fnf_term3Timeout <= 0) then {
                    _powerplayend = true;"powerplay_end" remoteExec ["playSound", allPlayers]; 
                    term3 spawn _hackTimeout;
                    uisleep 2; "powerplay_losinglose" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winningwin" remoteExec ["playSound", allPlayers select {side _x == _defenders}];
                  };
                };
	  case term4: {
                  if (fnf_term4Time <= 0) then {
                    powerplayend = true;
                    "powerplay_end" remoteExec ["playSound", allPlayers]; [term4, _attackers] spawn _hackComplete; 
                    uisleep 2; "powerplay_losingwin" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winninglose" remoteExec ["playSound", allPlayers select {side _x == _defenders}];}; 
                    
                  if (fnf_term4Timeout <= 0) then {
                    _powerplayend = true;"powerplay_end" remoteExec ["playSound", allPlayers]; 
                    term4 spawn _hackTimeout;
                    uisleep 2; "powerplay_losinglose" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winningwin" remoteExec ["playSound", allPlayers select {side _x == _defenders}];
                  };
                };
	  case term5: {
                   if (fnf_term5Time <= 0) then {
                    powerplayend = true;
                    "powerplay_end" remoteExec ["playSound", allPlayers]; [term5, _attackers] spawn _hackComplete; 
                    uisleep 2; "powerplay_losingwin" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winninglose" remoteExec ["playSound", allPlayers select {side _x == _defenders}];}; 
                    
                  if (fnf_term5Timeout <= 0) then {
                    _powerplayend = true;"powerplay_end" remoteExec ["playSound", allPlayers]; 
                    term5 spawn _hackTimeout;
                    uisleep 2; "powerplay_losinglose" remoteExec ["playSound", allPlayers select {side _x == _attackers}];
                    "powerplay_winningwin" remoteExec ["playSound", allPlayers select {side _x == _defenders}];
                  };
                };
  };

  
  uiSleep 1;


};

missionNamespace setvariable ["fnf_powerplayActive", false, true];
