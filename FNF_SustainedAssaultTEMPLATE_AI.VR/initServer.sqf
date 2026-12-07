
missionNamespace setvariable ["fnf_playercount", 1, true];
missionNamespace setvariable ["fnf_currenttier", 0, true];

missionNamespace setvariable ["fnf_opfor_ARCount", 0, true];
missionNamespace setvariable ["fnf_opfor_MGCount", 0, true];
missionNamespace setvariable ["fnf_blufor_ARCount", 0, true];
missionNamespace setvariable ["fnf_blufor_MGCount", 0, true];

missionNamespace setvariable ["fnf_PowerplayNumber", 1, true];

missionNamespace setvariable ["fnf_respawntime", 10, true];

missionNamespace setvariable ["fnf_winningsquad", "None", true];
missionNamespace setvariable ["fnf_susasstimeout", false, true];


[west, 1200] call BIS_fnc_respawnTickets;
[east, 1200] call BIS_fnc_respawnTickets;


"BLUSpawnFlag_1" setMarkerAlpha 0;
"OPFSpawnFlag_1" setMarkerAlpha 0;

"BLUSpawnFlag_2" setMarkerAlpha 0;
"OPFSpawnFlag_2" setMarkerAlpha 0;

"BLUSpawnFlag_3" setMarkerAlpha 0;
"OPFSpawnFlag_3" setMarkerAlpha 0;

"BLUSpawnFlag_4" setMarkerAlpha 0;
"OPFSpawnFlag_4" setMarkerAlpha 0;

//"BLUSectorFlag_1" setMarkerAlpha 0;
//"OPFSectorFlag_1" setMarkerAlpha 0;



//[missionNamespace, "respawnTicketsExhausted", {[west, 200] call BIS_fnc_respawnTickets; sleep 20; }] call BIS_fnc_addScriptedEventHandler;

// ====================================================================
// VANILLA REWRITE: Loop 1 (Ticket Protection Engine)
// ====================================================================
fnf_CatchWin_PFH = [] spawn {
    while {true} do {
        if ([east] call BIS_fnc_respawnTickets == 0) then { [east, 1] call BIS_fnc_respawnTickets; };
        if ([west] call BIS_fnc_respawnTickets == 0) then { [west, 1] call BIS_fnc_respawnTickets; }; 
        sleep 0.1; // Smooth 10Hz check instead of every single frame
    };
};

// ====================================================================
// VANILLA REWRITE: Loop 2 (Mission Time Limit Watcher)
// ====================================================================
fnf_CatchTime_PFH = [] spawn {
    while {true} do {
        // Native 'time' used here to replace the external framework tracking variable
        if ((fnf_missionTimelimit * 60) - time <= 2) then { 
            estimatedTimeLeft 99; 
            missionNamespace setVariable ["fnf_susasstimeout", true, true];
        };
        sleep 0.5;
    };
};

fnf_squadscoreboard = createHashMap;

{
 
 fnf_squadscoreboard set [str(_x), 0];
  
} forEach allGroups;

publicVariable "fnf_squadscoreboard";


nul = [fnf_sector_1] spawn {



while {(true)} do {  
  if ([west] call BIS_fnc_respawnTickets == 1) Then { 
  missionNamespace setvariable ["fnf_defendingSide", west, true];
  missionNamespace setvariable ["fnf_attackingSide", east, true]; 
  
  remoteExec ["fnf_fnc_displaysquadwinners", 2];
   uisleep 20;
   fnf_gameEnd = true;
   publicVariable "fnf_gameEnd";
   [fnf_attackingSide, "has successfully depleted the enemy tickets!"] spawn fnf_server_fnc_gameEnd;
   uisleep 200;

  };

  if ([east] call BIS_fnc_respawnTickets == 1) Then { 
   missionNamespace setvariable ["fnf_defendingSide", east, true];
   missionNamespace setvariable ["fnf_attackingSide", west, true];
   
   remoteExec ["fnf_fnc_displaysquadwinners", 2];
   uisleep 20;
   fnf_gameEnd = true;
   publicVariable "fnf_gameEnd";
   [fnf_attackingSide, "has successfully depleted the enemy tickets!"] spawn fnf_server_fnc_gameEnd;
   uisleep 200;
  };

  if (missionNamespace getvariable "fnf_susasstimeout") Then { 
   
   
   remoteExec ["fnf_fnc_displaysquadwinners", 2];
   uisleep 20;
   fnf_gameEnd = true;
   publicVariable "fnf_gameEnd";
    _blutickets = [west, 0] call BIS_fnc_respawnTickets;
    _opftickets = [east, 0] call BIS_fnc_respawnTickets;

  if (_blutickets > _opftickets) then {
  missionNamespace setvariable ["fnf_defendingSide", east, true];
  missionNamespace setvariable ["fnf_attackingSide", west, true];}; 
  
  if (_blutickets < _opftickets) then {
  missionNamespace setvariable ["fnf_defendingSide", west, true];
  missionNamespace setvariable ["fnf_attackingSide", east, true];}; 

   [fnf_attackingSide, "has the most tickets at game end!"] spawn fnf_server_fnc_gameEnd;
   uisleep 200;
  };

  uisleep 1;
  
};};




//

addMissionEventHandler ["EntityKilled", {
params ["_unit", "_killer", "_instigator", "_useEffects"];
	
if (isPlayer _killer) then
  {  

    [group _killer, 10, false] call fnf_fnc_addSquadPoints;
    
	}
}];

//

nul = [fnf_sector_1] spawn {while {true} do {
    publicVariable "fnf_squadscoreboard";
   _highvalue = 0;
   _winningsquad = "None";
   _secondsquad = "None";
   _thirdsquad = "None";  
   _fourthsquad = "None";  
   squadscoreboard = fnf_squadscoreboard;
   
   {
     
     if (_y > _highvalue ) then {_winningsquad = _x; _highvalue = _y;};

   } forEach squadscoreboard;

_highvalue = 0;
 squadscoreboard = fnf_squadscoreboard;

   {
     
     if ((_y > _highvalue) && (_x != _winningsquad)) then {_secondsquad = _x; _highvalue = _y;};

   } forEach squadscoreboard;

_highvalue = 0;
 squadscoreboard = fnf_squadscoreboard;

   {
     
     if ((_y > _highvalue) && (_x != _winningsquad) && (_x != _secondsquad)) then {_thirdsquad = _x; _highvalue = _y;};

   } forEach squadscoreboard;   

_highvalue = 0;
 squadscoreboard = fnf_squadscoreboard;

   {
     
     if ((_y > _highvalue) && (_x != _winningsquad) && (_x != _secondsquad) && (_x != _thirdsquad)) then {_fourthsquad = _x; _highvalue = _y;};

   } forEach squadscoreboard;   


missionNamespace setvariable ["fnf_winningsquad", _winningsquad, true];
missionNamespace setvariable ["fnf_secondsquad", _secondsquad, true];
missionNamespace setvariable ["fnf_thirdsquad", _thirdsquad, true];
missionNamespace setvariable ["fnf_fourthsquad", _fourthsquad, true];


uisleep 2;
};};


  [Sector1, "ownerChanged", {
    params[ "_sector", "_owner", "_ownerOld" ];
    
    if !( _owner isEqualTo sideUnknown ) then {
        _playerstoadd = allPlayers select {side _x == _owner};
        {
          if (_x inArea fnf_sector_1) then {[group _x, 20, true] call fnf_fnc_addSquadPoints;
          //["<t color='#00FF00' size='1'>Captured Control Point: +20"  + "</t><br/>", "PLAIN DOWN", -1, true, true] remoteExec ["titleText", _x, false];          
          };

        } forEach _playerstoadd;
    };
}] call BIS_fnc_addScriptedEventHandler;


nul = [fnf_sector_1] spawn {while {true} do {
_blutickets = 0;
_opftickets = 0;
_ticketdiff = 0;
_term = term1;
_powerplayno = 0;
_ppcooldown = 616;

  _powerplayno = missionNamespace getvariable "fnf_PowerplayNumber";
  
  _blutickets = [west, 0] call BIS_fnc_respawnTickets;
  _opftickets = [east, 0] call BIS_fnc_respawnTickets;

  _ticketdiff = _blutickets - _opftickets;

  if ((_ticketdiff < -100) && (_powerplayno < 6)) then {
       
    ["TaskAssigned", ["", "Powerplay is starting!"]] remoteExec ["BIS_fnc_showNotification"];
    "alarm" remoteExec ["playSound", allPlayers];
    "powerplay_countdown" remoteExec ["playSound", allPlayers];
    uisleep 1;
    "powerplay_losing" remoteExec ["playSound", allPlayers select {side _x == west}];
    "powerplay_winning" remoteExec ["playSound", allPlayers select {side _x == east}];
    
   
   uisleep 10;
   missionNamespace setvariable ["fnf_powerplayActive", true, true];

   switch (_powerplayno) do {
        case 1: {
          _term = term1;
        };
        case 2: {
          _term = term2;
        };
        case 3: {
          _term = term3;
        };
		    case 4: {
          _term = term4;
        };
		    case 5: {
          _term = term5;
        };
    };
    

    missionNamespace setvariable ["fnf_attackingSide", west, true];
    missionNamespace setvariable ["fnf_defendingSide", east, true];
    null = [_term, west, east] execvm "sauplink_server.sqf";
    [[_term, west, east], "sauplink_client.sqf"] remoteExec ["execVM", 0, true];
  
    _powerplayno = _powerplayno + 1;
    missionNamespace setvariable ["fnf_PowerplayNumber", _powerplayno];  
    publicvariable "fnf_PowerplayNumber";
    uisleep 1.5;
    "powerplay_target" remoteExec ["playSound", allPlayers select {side _x == west}];
    "powerplay_defend" remoteExec ["playSound", allPlayers select {side _x == east}];

    uisleep _ppcooldown;
  };

  if ((_ticketdiff > 100) && (_powerplayno < 6)) then {
   
    ["TaskAssigned", ["", "Powerplay is starting!"]] remoteExec ["BIS_fnc_showNotification"];
    "alarm" remoteExec ["playSound", allPlayers];
    "powerplay_countdown" remoteExec ["playSound", allPlayers];     
    uisleep 1;
     "powerplay_winning" remoteExec ["playSound", allPlayers select {side _x == west}];
    "powerplay_losing" remoteExec ["playSound", allPlayers select {side _x == east}];
    
  
    
   
   uisleep 10;
   missionNamespace setvariable ["fnf_powerplayActive", true, true];

   switch (_powerplayno) do {
        case 1: {
          _term = term1;
        };
        case 2: {
          _term = term2;
        };
        case 3: {
          _term = term3;
        };
		    case 4: {
          _term = term4;
        };
		    case 5: {
          _term = term5;
        };
    };
    
    missionNamespace setvariable ["fnf_attackingSide", east, true];
    missionNamespace setvariable ["fnf_defendingSide", west, true];
    null = [_term, east, west] execvm "sauplink_server.sqf"; 
    [[_term, east, west], "sauplink_client.sqf"] remoteExec ["execVM", 0, true];
  
    _powerplayno = _powerplayno + 1;
    missionNamespace setvariable ["fnf_PowerplayNumber", _powerplayno, true];  
    publicvariable "fnf_PowerplayNumber";
    uisleep 1.5;
    "powerplay_defend" remoteExec ["playSound", allPlayers select {side _x == west}];
    "powerplay_target" remoteExec ["playSound", allPlayers select {side _x == east}];
    
    uisleep _ppcooldown ;
    
  };


missionNamespace setvariable ["fnf_powerplayActive", false, true]; 
uisleep 1;


};};

nul = [fnf_sector_1] spawn {
     while {true} do {  
      uisleep 300;
      execVM "airdrop.sqf";
     };
};

nul = [fnf_sector_1] spawn {
  _newterm = spawnflag_5;

  while {true} do {  
  _oldterm = [_newterm];
  _terms = [spawnflag_5, spawnflag_5_pos1, spawnflag_5_pos2, spawnflag_5_pos3, spawnflag_5_pos4];
  _newterms = _terms - _oldterm;
  _newterm = selectRandom _newterms;
  _newpos = getPosATL (_newterm);
  uisleep 270;
  ["ControlPoint", ["", "Comms Station will move in 30 seconds!"]] remoteExec ["BIS_fnc_showNotification"];
  uisleep 30;
  spawnflag_5 setPosATL _newpos;
  west_MSP_5 setPosATL _newpos;
  east_MSP_5 setPosATL _newpos;
  "spawntext_5" setMarkerPos _newpos;
  "spawnmk_5" setMarkerPos _newpos;
  ["ControlPoint", ["", "Comms Station has moved!"]] remoteExec ["BIS_fnc_showNotification"];
  
};};

nul = [fnf_sector_1] spawn {
uiSleep 120;  
_HVTNo = 1; 

while {true} do {   
  _nearplayers = [];//allUnits select {(_x group )};
  _squad = missionNamespace getvariable "fnf_winningsquad";

  {
    _thisgroup = str(group _x); 
    
		
		If (_thisgroup == _squad && (isplayer _x)) then {_nearplayers pushBack _x;};

  } forEach allUnits;
  

  _count = count _nearplayers;

  If (_count > 0 && (count allPlayers) > 5) then {
  _hvt = selectRandom _nearplayers;
  _defendside = side _hvt;
  _attackside = west;
  switch (_defendside)  do {
      case east: {_attackside = west};
      case west: {_attackside = east};
  };
  ["HVT", ["", Format["%1 has been designated a High Value Target%2", name _hvt,"!"]]] remoteExec ["BIS_fnc_showNotification"];
  [
    _defendside,
    format["HVTDefTask%1", _HVTNo],
    ["", "Protect " + name _hvt, ""],
     objNull,
    "CREATED"
  ] call BIS_fnc_taskCreate;
  [
    _attackside,
    format["HVTAttTask%1", _HVTNo],
    ["", "Eliminate " + name _hvt, ""],
    objNull,
    "CREATED"
  ] call BIS_fnc_taskCreate;
  

  _ending = "none";
  _counter = 120;
  
  while {_ending == "none"} do {  
  _counter = _counter - 1;
   [Format["HVTAttTask%1", _HVTNo], [_hvt,true]] call BIS_fnc_taskSetDestination;
   [Format["HVTDefTask%1", _HVTNo], [_hvt,true]] call BIS_fnc_taskSetDestination;

   if (!alive _hvt) then {_ending = "attackwin"};
   if (_counter < 1) then {_ending = "defendwin"};
  sleep 1;
  };
  

  switch (_ending)  do {
      case "attackwin": 
        { [Format["HVTDefTask%1", _HVTNo], "FAILED", false] call BIS_fnc_taskSetState;
          [Format["HVTAttTask%1", _HVTNo], "SUCCEEDED", false] call BIS_fnc_taskSetState;
          [_defendside, -20] call BIS_fnc_respawnTickets;          
          ["HVT", ["", Format["%1 has been eliminated%2", name _hvt,"!"]]] remoteExec ["BIS_fnc_showNotification"];
        };
      case "defendwin": 
      {
        [Format["HVTDefTask%1", _HVTNo], "SUCCEEDED", false] call BIS_fnc_taskSetState;
        [Format["HVTAttTask%1", _HVTNo], "FAILED", false] call BIS_fnc_taskSetState;
        ["HVT", ["", Format["%1 has survived%2", name _hvt,"!"]]] remoteExec ["BIS_fnc_showNotification"];
      };
  };

  uiSleep 290;
  _HVTNo = _HVTNo + 1;
  };
  uiSleep 10; 
  
  };
};

  while {true} do {

	uisleep 2;
 
  _tier = 0;
  

 missionNamespace setvariable ["fnf_playercount", (count allPlayers), true];

  publicvariable "fnf_playercount";
  publicvariable "fnf_currenttier";
 
  if (missionNamespace getvariable "fnf_playercount" > 5) then {_tier = 1};
  if (missionNamespace getvariable "fnf_playercount" > 11) then {_tier = 2};
  if (missionNamespace getvariable "fnf_playercount" > 19) then {_tier = 3};

  

  switch (_tier) do {
    case 1: {
            if (missionNamespace getvariable "fnf_currenttier" !=1) then {

            missionNamespace setvariable ["fnf_currenttier", 1];
            publicvariable "fnf_currenttier";
            
            missionNamespace setvariable ["fnf_opfor_ARCount", 1, true];
            missionNamespace setvariable ["fnf_blufor_ARCount", 1, true];    
            missionNamespace setvariable ["fnf_respawntime", 20, true];      
            
            };
            };
    case 2: {
            if (missionNamespace getvariable "fnf_currenttier" !=2) then {

            missionNamespace setvariable ["fnf_currenttier", 2, true];
             publicvariable "fnf_currenttier";

            
            missionNamespace setvariable ["fnf_opfor_MGCount", 1, true];            
            missionNamespace setvariable ["fnf_blufor_MGCount", 1, true];
            missionNamespace setvariable ["fnf_respawntime", 30, true];   
             
            };
            


            };
    case 3: {
            if (missionNamespace getvariable "fnf_currenttier" !=3) then {

            missionNamespace setvariable ["fnf_currenttier", 3, true];
            publicvariable "fnf_currenttier";

            
            if (missionNamespace getvariable "fnf_opfor_ARCount" == 0) then {missionNamespace setvariable ["fnf_opfor_ARCount", 1, true];} else {missionNamespace setvariable ["fnf_opfor_ARCount", 2, true];}; 
            if (missionNamespace getvariable "fnf_opfor_MGCount" == 0) then {missionNamespace setvariable ["fnf_opfor_MGCount", 1, true];} else {missionNamespace setvariable ["fnf_opfor_MGCount", 2, true];}; 
            if (missionNamespace getvariable "fnf_blufor_ARCount" == 0) then {missionNamespace setvariable ["fnf_blufor_ARCount", 1, true];} else {missionNamespace setvariable ["fnf_blufor_ARCount", 2, true];}; 
            if (missionNamespace getvariable "fnf_blufor_MGCount" == 0) then {missionNamespace setvariable ["fnf_blufor_MGCount", 1, true];} else {missionNamespace setvariable ["fnf_blufor_MGCount", 2, true];}; 
            missionNamespace setvariable ["fnf_respawntime", 40];   
            };           
            };
    default {};
  	}; 


  publicvariable "fnf_opfor_ARCount";
  publicvariable "fnf_opfor_MGCount";
  publicvariable "fnf_blufor_ARCount";
  publicvariable "fnf_blufor_MGCount";
  publicvariable "fnf_respawntime";
  

  /*
  {
    _groupname = str(_x);
    _display = false;
    _totalscore = 0;

    {
       if (isplayer _x) then {_display = true;
       _scores = getPlayerScores _x;
       _kills = (_scores select 0) * 99;
       _points = (_scores select 5);
       _totalscore = _totalscore + _kills + _points;
       };


    } forEach Units _x;  
    
  if (_display == true) then {systemChat str(_totalscore);};

  } forEach allGroups;
*/

};
  

